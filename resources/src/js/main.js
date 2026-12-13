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

  // Abstract toggle (article list cards)
  document.querySelectorAll('[data-abstract-target]').forEach((btn) => {
    const targetId = btn.getAttribute('data-abstract-target');
    const panel = targetId ? document.getElementById(targetId) : null;
    if (!panel) return;
    btn.addEventListener('click', () => {
      const expanded = btn.getAttribute('aria-expanded') === 'true';
      btn.setAttribute('aria-expanded', expanded ? 'false' : 'true');
      panel.hidden = expanded;
    });
  });

  // Citation modal (detail page + list cards)
  const citeButtons = Array.from(document.querySelectorAll('[data-ay-cite-open]'));
  let modal = document.getElementById('ay-cite-modal');
  let close = document.querySelector('[data-ay-cite-close]');
  let copy = document.querySelector('[data-ay-cite-copy]');
  let text = document.getElementById('ay-cite-modal-text');
  if (citeButtons.length && !modal) {
    modal = document.createElement('div');
    modal.id = 'ay-cite-modal';
    modal.className = 'fixed inset-0 z-50 hidden items-center justify-center bg-maroon-950/70 p-4';
    modal.setAttribute('role', 'dialog');
    modal.setAttribute('aria-modal', 'true');
    modal.innerHTML = '<div class="bg-surface-white dark:bg-maroon-900 border border-gold-500/30 rounded-md max-w-lg w-full p-5 shadow-2xl"><div class="flex items-center justify-between gap-4 mb-4"><h3 class="font-display text-lg font-bold text-maroon-900 dark:text-gold-300">Citation</h3><button type="button" data-ay-cite-close class="inline-flex items-center justify-center w-10 h-10 rounded hover:bg-ivory-50 dark:hover:bg-maroon-800 text-ink-600 dark:text-gold-300" aria-label="Close"><i class="bx bx-x text-2xl" aria-hidden="true"></i></button></div><p id="ay-cite-modal-text" class="text-sm text-ink-900 dark:text-ivory-50 bg-ivory-50 dark:bg-maroon-950/40 p-4 rounded border border-border-subtle dark:border-gold-500/15 select-all break-words"></p><div class="mt-4 flex justify-end"><button type="button" data-ay-cite-copy class="btn-glossy-gold inline-flex items-center gap-2 px-4 py-2.5 rounded font-semibold min-h-[44px]" data-copy-label="Copy" data-copied-label="Copied"><i class="bx bx-copy" aria-hidden="true"></i><span>Copy</span></button></div></div>';
    document.body.appendChild(modal);
    close = modal.querySelector('[data-ay-cite-close]');
    copy = modal.querySelector('[data-ay-cite-copy]');
    text = modal.querySelector('#ay-cite-modal-text');
    const title = modal.querySelector('h3');
    const first = citeButtons[0];
    if (title && first.dataset.citeTitleLabel) title.textContent = first.dataset.citeTitleLabel;
    if (copy && first.dataset.copyLabel) { copy.setAttribute('data-copy-label', first.dataset.copyLabel); copy.querySelector('span').textContent = first.dataset.copyLabel; }
    if (copy && first.dataset.copiedLabel) copy.setAttribute('data-copied-label', first.dataset.copiedLabel);
  }
  if (citeButtons.length && modal && text) {
    const show = (value) => { text.textContent = value || ''; modal.classList.remove('hidden'); modal.classList.add('flex'); };
    const hide = () => { modal.classList.add('hidden'); modal.classList.remove('flex'); };
    citeButtons.forEach((btn) => {
      btn.addEventListener('click', () => {
        if (copy) {
          if (btn.dataset.copyLabel) { copy.setAttribute('data-copy-label', btn.dataset.copyLabel); const s = copy.querySelector('span'); if (s) s.textContent = btn.dataset.copyLabel; }
          if (btn.dataset.copiedLabel) copy.setAttribute('data-copied-label', btn.dataset.copiedLabel);
        }
        const title = modal.querySelector('h3');
        if (title && btn.dataset.citeTitleLabel) title.textContent = btn.dataset.citeTitleLabel;
        show(btn.getAttribute('data-citation') || '');
      });
    });
    if (close) close.addEventListener('click', hide);
    modal.addEventListener('click', (e) => { if (e.target === modal) hide(); });
    document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && !modal.classList.contains('hidden')) hide(); });
    if (copy && !copy.dataset.ayBound) {
      copy.dataset.ayBound = '1';
      copy.addEventListener('click', async () => {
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

function initUserDropdown() {
  const menu = document.getElementById('navigationUser');
  if (!menu) return;
  const items = Array.from(menu.querySelectorAll(':scope > li')).filter((li) => li.querySelector(':scope > ul'));
  if (!items.length) return;

  const closeAll = (except) => {
    items.forEach((li) => {
      if (except && li === except) return;
      const trigger = li.querySelector(':scope > a');
      li.classList.remove('is-open');
      if (trigger) trigger.setAttribute('aria-expanded', 'false');
    });
  };

  items.forEach((li) => {
    const trigger = li.querySelector(':scope > a');
    const submenu = li.querySelector(':scope > ul');
    if (!trigger || !submenu) return;
    li.classList.add('has-submenu');
    trigger.setAttribute('aria-haspopup', 'true');
    trigger.setAttribute('aria-expanded', 'false');
    trigger.addEventListener('click', (e) => {
      e.preventDefault();
      e.stopPropagation();
      const opening = !li.classList.contains('is-open');
      closeAll(li);
      li.classList.toggle('is-open', opening);
      trigger.setAttribute('aria-expanded', opening ? 'true' : 'false');
    });
  });

  document.addEventListener('click', (e) => {
    if (!menu.contains(e.target)) closeAll();
  });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') closeAll();
  });
  menu.addEventListener('click', (e) => {
    const link = e.target.closest('li > ul a');
    if (link) closeAll();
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
initUserDropdown();
initArticlePage();
initInstallPrompt();
initServiceWorker();
