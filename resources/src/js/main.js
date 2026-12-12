import '../css/app.css';
import { createApp, defineComponent, h } from 'vue';
import Swal from 'sweetalert2';

function readThemeConfig() {
  const el = document.getElementById('ayarrasuli-config');
  if (!el) return {};
  try {
    return JSON.parse(el.textContent || '{}');
  } catch {
    return {};
  }
}

const config = readThemeConfig();
window.AyArrasuli = window.AyArrasuli || {};
window.AyArrasuli.config = config;
window.AyArrasuli.notify = (options = {}) => Swal.fire({
  confirmButtonColor: '#3D0A14',
  cancelButtonColor: '#574E50',
  ...options,
});

function prefersDark() {
  return window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
}

function resolveMode(mode) {
  if (mode === 'system') return prefersDark() ? 'dark' : 'light';
  return mode === 'dark' ? 'dark' : 'light';
}

function applyColorMode(mode) {
  const resolved = resolveMode(mode);
  document.documentElement.classList.toggle('dark', resolved === 'dark');
  document.querySelectorAll('[data-color-mode-toggle]').forEach((btn) => {
    btn.setAttribute('aria-pressed', resolved === 'dark' ? 'true' : 'false');
    const icon = btn.querySelector('i');
    if (icon) icon.className = resolved === 'dark' ? 'bx bx-sun text-lg' : 'bx bx-moon text-lg';
  });
  return resolved;
}

function initColorMode() {
  const mode = localStorage.getItem('ayarrasuli-color-mode') || config.defaultColorMode || 'light';
  applyColorMode(mode);
  document.querySelectorAll('[data-color-mode-toggle]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const current = localStorage.getItem('ayarrasuli-color-mode') || config.defaultColorMode || 'light';
      const next = resolveMode(current) === 'dark' ? 'light' : 'dark';
      localStorage.setItem('ayarrasuli-color-mode', next);
      applyColorMode(next);
    });
  });
  if (window.matchMedia) {
    window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => {
      const current = localStorage.getItem('ayarrasuli-color-mode') || config.defaultColorMode || 'light';
      if (current === 'system') applyColorMode('system');
    });
  }
}

function initArticlePage() {
  const tabs = Array.from(document.querySelectorAll('[data-ay-abstract-tab]'));
  if (tabs.length) {
    const panels = Array.from(document.querySelectorAll('.ay-abs-panel'));
    tabs.forEach((tab) => {
      tab.addEventListener('click', () => {
        const target = tab.getAttribute('data-ay-abstract-tab');
        tabs.forEach((t) => {
          const active = t === tab;
          t.setAttribute('aria-selected', active ? 'true' : 'false');
          t.classList.toggle('bg-maroon-900', active);
          t.classList.toggle('text-surface-white', active);
          t.classList.toggle('border-maroon-900', active);
          t.classList.toggle('bg-ivory-50', !active);
          t.classList.toggle('dark:bg-maroon-950', !active);
          t.classList.toggle('text-ink-900', !active);
          t.classList.toggle('dark:text-gold-300', !active);
          t.classList.toggle('border-border-subtle', !active);
        });
        panels.forEach((p) => { p.hidden = p.id !== target; });
      });
    });
  }

  const open = document.querySelector('[data-ay-cite-open]');
  const modal = document.getElementById('ay-cite-modal');
  const close = document.querySelector('[data-ay-cite-close]');
  const copy = document.querySelector('[data-ay-cite-copy]');
  const text = document.getElementById('ay-cite-modal-text');
  if (open && modal && text) {
    const show = () => { text.textContent = open.getAttribute('data-citation') || ''; modal.classList.remove('hidden'); modal.classList.add('flex'); };
    const hide = () => { modal.classList.add('hidden'); modal.classList.remove('flex'); };
    open.addEventListener('click', show);
    if (close) close.addEventListener('click', hide);
    modal.addEventListener('click', (e) => { if (e.target === modal) hide(); });
    document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && !modal.classList.contains('hidden')) hide(); });
    if (copy) copy.addEventListener('click', async () => {
      const value = text.textContent || '';
      try { await navigator.clipboard.writeText(value); } catch (e) {
        const ta = document.createElement('textarea'); ta.value = value; ta.style.position = 'fixed'; ta.style.opacity = '0';
        document.body.appendChild(ta); ta.select(); try { document.execCommand('copy'); } catch (e2) {} document.body.removeChild(ta);
      }
      const label = copy.querySelector('span');
      const copied = copy.getAttribute('data-copied-label') || '';
      const normal = copy.getAttribute('data-copy-label') || '';
      if (label && copied) { label.textContent = copied; setTimeout(() => { label.textContent = normal; }, 1500); }
    });
  }
}

function initMobileNav() {
  const toggle = document.querySelector('[data-mobile-nav-toggle]');
  const panel = document.getElementById('siteNavPanel');
  if (!toggle || !panel) return;
  const setOpen = (open) => {
    toggle.setAttribute('aria-expanded', open ? 'true' : 'false');
    panel.classList.toggle('hidden', !open);
    panel.classList.toggle('block', open);
    const icon = toggle.querySelector('i');
    if (icon) icon.className = open ? 'bx bx-x text-2xl' : 'bx bx-menu text-2xl';
  };
  setOpen(false);
  toggle.addEventListener('click', () => setOpen(toggle.getAttribute('aria-expanded') !== 'true'));
  window.addEventListener('resize', () => {
    if (window.innerWidth >= 1024) {
      panel.classList.remove('hidden', 'block');
      toggle.setAttribute('aria-expanded', 'false');
      const icon = toggle.querySelector('i');
      if (icon) icon.className = 'bx bx-menu text-2xl';
    } else if (toggle.getAttribute('aria-expanded') !== 'true') {
      panel.classList.add('hidden');
      panel.classList.remove('block');
    }
  });
}

function initInstallPrompt() {
  const roots = Array.from(document.querySelectorAll('#ay-install-root, .ay-install-root-host, [data-ay-install-root]'));
  if (!roots.length || !config.enablePwa || !config.showInstallButton) return;
  const isStandalone = window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone;
  if (isStandalone) return;

  const state = { canInstall: false, deferred: null, listeners: new Set() };
  const notify = () => state.listeners.forEach((fn) => fn());
  window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault();
    state.deferred = e;
    state.canInstall = true;
    notify();
  });
  window.addEventListener('appinstalled', () => {
    state.deferred = null;
    state.canInstall = false;
    notify();
  });

  roots.forEach((root) => {
    if (root.dataset.ayInstallMounted === '1') return;
    root.dataset.ayInstallMounted = '1';
    const InstallButton = defineComponent({
      name: 'AyInstallButton',
      data() {
        return {
          localTick: 0,
          label: root.dataset.label || '',
          labelShort: root.dataset.labelShort || '',
        };
      },
      mounted() {
        this._sync = () => { this.localTick += 1; };
        state.listeners.add(this._sync);
      },
      beforeUnmount() {
        state.listeners.delete(this._sync);
      },
      methods: {
        async install() {
          if (!state.deferred) return;
          state.deferred.prompt();
          try { await state.deferred.userChoice; } finally {
            state.deferred = null;
            state.canInstall = false;
            notify();
          }
        },
      },
      render() {
        void this.localTick;
        if (!state.canInstall) return null;
        return h('button', {
          type: 'button',
          class: 'btn-glossy-gold inline-flex items-center gap-2 px-3 sm:px-4 py-2.5 rounded-md text-sm font-semibold focus:outline-none focus:ring-2 focus:ring-gold-300 min-h-[44px]',
          onClick: this.install,
          'aria-label': this.label,
        }, [
          h('i', { class: 'bx bx-download', 'aria-hidden': 'true' }),
          h('span', { class: 'hidden sm:inline' }, this.label),
          h('span', { class: 'sm:hidden' }, this.labelShort),
        ]);
      },
    });
    createApp(InstallButton).mount(root);
  });
}

function initServiceWorker() {
  if (!config.enablePwa || !config.swUrl) return;
  if (!('serviceWorker' in navigator)) return;
  const isLocalhost = ['localhost', '127.0.0.1', '::1'].includes(window.location.hostname);
  if (window.location.protocol !== 'https:' && !isLocalhost) return;
  window.addEventListener('load', () => {
    navigator.serviceWorker.register(config.swUrl, { scope: config.pwaScope || './' }).catch(() => {});
  });
}

initColorMode();
initMobileNav();
initArticlePage();
initInstallPrompt();
initServiceWorker();
