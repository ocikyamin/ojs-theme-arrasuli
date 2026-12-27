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
    const i18n = config.i18n || {};
    const first = citeButtons[0];
    const citeTitle = first.dataset.citeTitleLabel || i18n.citeTitle || '';
    const closeLabel = i18n.close || '';
    const copyLabel = first.dataset.copyLabel || i18n.copy || '';
    const copiedLabel = first.dataset.copiedLabel || i18n.copied || '';
    modal = document.createElement('div');
    modal.id = 'ay-cite-modal';
    modal.className = 'fixed inset-0 z-50 hidden items-center justify-center bg-maroon-950/70 p-4';
    modal.setAttribute('role', 'dialog');
    modal.setAttribute('aria-modal', 'true');
    modal.innerHTML = '<div class="bg-surface-white dark:bg-maroon-900 border border-gold-500/30 rounded-md max-w-lg w-full p-5 shadow-2xl"><div class="flex items-center justify-between gap-4 mb-4"><h3 class="font-display text-lg font-bold text-maroon-900 dark:text-gold-300"></h3><button type="button" data-ay-cite-close class="inline-flex items-center justify-center w-10 h-10 rounded hover:bg-ivory-50 dark:hover:bg-maroon-800 text-ink-600 dark:text-gold-300"><i class="bx bx-x text-2xl" aria-hidden="true"></i></button></div><p id="ay-cite-modal-text" class="text-sm text-ink-900 dark:text-ivory-50 bg-ivory-50 dark:bg-maroon-950/40 p-4 rounded border border-border-subtle dark:border-gold-500/15 select-all break-words"></p><div class="mt-4 flex justify-end"><button type="button" data-ay-cite-copy class="btn-glossy-gold inline-flex items-center gap-2 px-4 py-2.5 rounded font-semibold min-h-[44px]"><i class="bx bx-copy" aria-hidden="true"></i><span></span></button></div></div>';
    document.body.appendChild(modal);
    close = modal.querySelector('[data-ay-cite-close]');
    copy = modal.querySelector('[data-ay-cite-copy]');
    text = modal.querySelector('#ay-cite-modal-text');
    const title = modal.querySelector('h3');
    if (title) title.textContent = citeTitle;
    if (close && closeLabel) close.setAttribute('aria-label', closeLabel);
    if (copy) {
      if (copyLabel) { copy.setAttribute('data-copy-label', copyLabel); const s = copy.querySelector('span'); if (s) s.textContent = copyLabel; }
      if (copiedLabel) copy.setAttribute('data-copied-label', copiedLabel);
    }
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
          const ta = document.createElement('textarea');
          ta.value = value;
          ta.className = 'ay-copy-fallback-textarea';
          document.body.appendChild(ta);
          ta.select();
          try { document.execCommand('copy'); } catch (e2) {}
          document.body.removeChild(ta);
        }
        const label = copy.querySelector('span');
        const copied = copy.getAttribute('data-copied-label') || '';
        const normal = copy.getAttribute('data-copy-label') || '';
        if (label && copied) { label.textContent = copied; setTimeout(() => { label.textContent = normal; }, 1500); }
      });
    }
  }

  // Share / copy article link
  const shareCopyButtons = Array.from(document.querySelectorAll('[data-ay-share-copy]'));
  shareCopyButtons.forEach((btn) => {
    if (btn.dataset.ayShareBound) return;
    btn.dataset.ayShareBound = '1';
    btn.addEventListener('click', async () => {
      const value = btn.getAttribute('data-share-url') || window.location.href;
      try {
        await navigator.clipboard.writeText(value);
      } catch (e) {
        const ta = document.createElement('textarea');
        ta.value = value;
        ta.className = 'ay-copy-fallback-textarea';
        document.body.appendChild(ta);
        ta.focus();
        ta.select();
        try { document.execCommand('copy'); btn.innerHTML = copied; setTimeout(() => (btn.innerHTML = original), 1600); } catch (_) {}
        document.body.removeChild(ta);
      }
      const label = btn.querySelector('[data-ay-share-copy-label]') || btn.querySelector('span');
      const copied = btn.getAttribute('data-copied-label') || '';
      const normal = btn.getAttribute('data-copy-label') || '';
      if (label && copied) {
        label.textContent = copied;
        setTimeout(() => { label.textContent = normal; }, 1500);
      }
    });
  });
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

function initNavDropdown(menu, { navigateOnSecondClick = false } = {}) {
  if (!menu) return;
  const items = Array.from(menu.querySelectorAll(':scope > li')).filter((li) => li.querySelector(':scope > ul'));
  if (!items.length) return;

  let lastOpenedTrigger = null;

  const closeAll = (except) => {
    items.forEach((li) => {
      if (except && li === except) return;
      const trigger = li.querySelector(':scope > a');
      li.classList.remove('is-open');
      if (trigger) trigger.setAttribute('aria-expanded', 'false');
      if (trigger && trigger === lastOpenedTrigger) lastOpenedTrigger = null;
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
      // Primary menu: first click opens the submenu, second click navigates.
      if (navigateOnSecondClick && li.classList.contains('is-open')) return;
      e.preventDefault();
      e.stopPropagation();
      const opening = !li.classList.contains('is-open');
      closeAll(li);
      li.classList.toggle('is-open', opening);
      trigger.setAttribute('aria-expanded', opening ? 'true' : 'false');
      lastOpenedTrigger = opening ? trigger : null;
    });
  });

  document.addEventListener('click', (e) => {
    if (!menu.contains(e.target)) closeAll();
  });
  document.addEventListener('keydown', (e) => {
    if (e.key !== 'Escape') return;
    const wasOpen = items.some((li) => li.classList.contains('is-open'));
    const triggerToFocus = lastOpenedTrigger;
    closeAll();
    if (wasOpen && triggerToFocus) triggerToFocus.focus();
  });
  menu.addEventListener('click', (e) => {
    const link = e.target.closest('li > ul a');
    if (link) closeAll();
  });

  // Reset open state when crossing the desktop/mobile breakpoint so a
  // click-opened (or accordion-opened) submenu never gets stuck.
  let isDesktop = window.innerWidth >= 1024;
  window.addEventListener('resize', () => {
    const nowDesktop = window.innerWidth >= 1024;
    if (nowDesktop !== isDesktop) {
      isDesktop = nowDesktop;
      closeAll();
    }
  });
}

// OJS load_menu does not emit current/aria-current markers for nav items,
// so mark the item matching the current URL ourselves. The matching <li>
// gets .current (existing theme styles) and the link gets aria-current.
function markCurrentNavItems(menu) {
  if (!menu) return;

  const normalizePath = (pathname) => {
    const parts = pathname.split('/').filter(Boolean);
    const idx = parts.indexOf('index.php');
    if (idx < 0) return `/${parts.join('/')}`;
    const rest = parts.slice(idx + 1);
    // Drop the locale segment after the journal/context path
    // ([journal, locale, ...page]) so locale-less visits still match.
    if (rest.length >= 3 && /^[a-z]{2}(_[A-Za-z]{2})?$/.test(rest[1])) rest.splice(1, 1);
    return `/${rest.join('/')}`;
  };

  const currentKey = normalizePath(window.location.pathname);
  menu.querySelectorAll('li > a').forEach((link) => {
    const href = link.getAttribute('href');
    if (!href) return;
    let url;
    try {
      url = new URL(href, window.location.href);
    } catch {
      return;
    }
    if (url.origin !== window.location.origin) return;
    if (normalizePath(url.pathname) !== currentKey) return;

    link.setAttribute('aria-current', 'page');
    const li = link.closest('li');
    if (!li) return;
    li.classList.add('current');

    // Also mark the ancestor top-level item when this is a submenu link.
    const submenu = li.closest('ul');
    if (submenu && submenu !== menu && submenu.parentElement) {
      const parentLi = submenu.parentElement.closest('li');
      if (parentLi && parentLi !== li) parentLi.classList.add('current');
    }
  });
}

function initUserDropdown() {
  const userMenu = document.getElementById('navigationUser');
  const primaryMenu = document.getElementById('navigationPrimary');
  initNavDropdown(userMenu);
  initNavDropdown(primaryMenu, { navigateOnSecondClick: true });
  markCurrentNavItems(primaryMenu);
  markCurrentNavItems(userMenu);
}

function initInstallPrompt() {
  const roots = Array.from(document.querySelectorAll('#ay-install-root, .ay-install-root-host, [data-ay-install-root]'));
  if (!roots.length || !config.enablePwa || !config.showInstallButton) return;
  const isStandalone = window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone;
  if (isStandalone) return;

  const state = { installed: false, deferred: null, listeners: new Set() };
  const notify = () => state.listeners.forEach((fn) => fn());
  window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault();
    state.deferred = e;
    notify();
  });
  window.addEventListener('appinstalled', () => {
    state.deferred = null;
    state.installed = true;
    notify();
  });

  const showInstallHelp = () => {
    const i18n = config.i18n || {};
    const ua = window.navigator.userAgent || '';
    const isIos = /iphone|ipad|ipod/i.test(ua);
    const isAndroid = /android/i.test(ua);
    let text = i18n.installHelp || '';
    if (isIos && i18n.installHelpIos) text = i18n.installHelpIos;
    else if (isAndroid && i18n.installHelpAndroid) text = i18n.installHelpAndroid;
    if (!text) return;
    window.AyArrasuli.notify({
      title: i18n.installTitle || '',
      text,
      confirmButtonText: i18n.close || 'OK',
    });
  };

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
          installedLabel: root.dataset.labelInstalled || '',
          compact: root.dataset.compact === '1',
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
          if (state.deferred) {
            const promptEvent = state.deferred;
            state.deferred = null;
            promptEvent.prompt();
            try {
              const choice = await promptEvent.userChoice;
              if (choice && choice.outcome === 'accepted') {
                state.installed = true;
              }
            } finally {
              notify();
            }
            return;
          }
          showInstallHelp();
        },
      },
      render() {
        void this.localTick;
        if (state.installed) return null;
        const label = this.label;
        const compact = this.compact;
        return h('button', {
          type: 'button',
          class: compact
            ? 'inline-flex items-center justify-center w-10 h-10 rounded-full bg-white border border-gold-500 text-gold-600 hover:bg-gold-300/20 hover:text-maroon-900 focus:outline-none focus:ring-2 focus:ring-gold-500'
            : 'btn-glossy-gold inline-flex items-center gap-2 px-3 sm:px-4 py-2.5 rounded-md text-sm font-semibold focus:outline-none focus:ring-2 focus:ring-gold-300 min-h-[44px]',
          onClick: this.install,
          'aria-label': label,
          title: label,
        }, compact
          ? [h('i', { class: 'bx bx-download text-xl', 'aria-hidden': 'true' })]
          : [
              h('i', { class: 'bx bx-download', 'aria-hidden': 'true' }),
              h('span', { class: 'hidden sm:inline' }, label),
              h('span', { class: 'sm:hidden' }, this.labelShort || label),
            ]);
      },
    });
    createApp(InstallButton).mount(root);
  });
}

function initServiceWorker() {
  if (!('serviceWorker' in navigator)) {
    return;
  }
  const root = document.querySelector('[data-theme-root]');
  const baseUrl = window.OJS_BASE_URL || root?.dataset.baseUrl || '';
  const swUrl = root?.dataset.swUrl || (baseUrl ? `${baseUrl}/sw.js` : '');
  if (!swUrl) {
    return;
  }
  let scope = root?.dataset.swScope || (baseUrl ? `${baseUrl}/` : '/');
  try {
    const u = new URL(swUrl, window.location.origin);
    const fromQuery = u.searchParams.get('scope');
    if (fromQuery) scope = fromQuery;
  } catch (e) {}
  window.addEventListener('load', () => {
    navigator.serviceWorker.register(swUrl, { scope }).catch(() => {});
  });
}

function initHeaderOverlay() {
  const header = document.querySelector('[data-ay-header-overlay]');
  if (!header) return;
  const mainbar = header.querySelector('.ay-mainbar--overlay');
  if (!mainbar) return;
  const setHeight = () => {
    const h = `${header.offsetHeight}px`;
    document.documentElement.style.setProperty('--ay-header-h', h);
    header.style.setProperty('--ay-header-h', h);
  };
  const onScroll = () => {
    mainbar.classList.toggle('is-scrolled', window.scrollY > 10);
  };
  setHeight();
  onScroll();
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', setHeight);
  window.addEventListener('load', setHeight, { once: true });
}

initColorMode();
initMobileNav();
initUserDropdown();
initArticlePage();
initInstallPrompt();
initServiceWorker();
initHeaderOverlay();
