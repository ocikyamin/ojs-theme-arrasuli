function initThemeOptionPlaceholders() {
  const lang = (document.documentElement.lang || '').toLowerCase();
  const id = lang.startsWith('id');
  const map = {
    primaryCtaLabel: id ? 'Contoh: Kirim Naskah' : 'Example: Submit Manuscript',
    primaryCtaUrl: id ? 'Contoh: https://jurnal.contoh.ac.id/about/submissions' : 'Example: https://journal.example.org/about/submissions',
    secondaryCtaLabel: id ? 'Contoh: Edisi Terkini' : 'Example: Current Issue',
    secondaryCtaUrl: id ? 'Contoh: https://jurnal.contoh.ac.id/issue/current' : 'Example: https://journal.example.org/issue/current',
    heroDoiPrefix: 'Contoh: 10.12345',
    heroIndexing: id ? 'Contoh: DOAJ, SINTA, Google Scholar' : 'Example: DOAJ, SINTA, Google Scholar',
    heroReviewTime: id ? 'Contoh: 4-8 minggu / Double Blind' : 'Example: 4-8 weeks / Double Blind',
    heroBadgeLabel: id ? 'Contoh: AKREDITASI SINTA 4' : 'Example: PEER-REVIEWED OPEN ACCESS',
    heroTitle: id ? 'Contoh: AR-RASULI: Jurnal Pendidikan Islam' : 'Example: Journal Title',
    heroTagline: id ? 'Contoh: Jurnal Kajian Tarbiyah Islamiyah' : 'Example: Journal of Islamic Education Studies',
    heroSubtitle: id ? 'Contoh: Deskripsi singkat fokus dan ruang lingkup jurnal.' : 'Example: Short description of the journal focus and scope.',
    articleTemplateUrl: id ? 'Contoh: https://contoh.ac.id/template-artikel.docx' : 'Example: https://example.org/article-template.docx',
    articleTemplateImageUrl: id ? 'Contoh: https://contoh.ac.id/gambar-template.png' : 'Example: https://example.org/template-image.png',
    footerAddress: id ? 'Contoh: Jl. Contoh No. 1, Kota, Provinsi' : 'Example: 123 Example St., City, Country',
    footerNote: id ? 'Contoh: Diterbitkan oleh Lembaga ...' : 'Example: Published by ...',
    footerMapEmbed: id ? 'Tempel kode <iframe> Google Maps di sini' : 'Paste the Google Maps <iframe> embed code here',
    footerHyperlinks: id ? 'Contoh: DOAJ|https://doaj.org' : 'Example: DOAJ|https://doaj.org'
  };

  const apply = () => {
    Object.keys(map).forEach((name) => {
      const selector = `input[name="${name}"], textarea[name="${name}"], input[name^="${name}-"], textarea[name^="${name}-"], input[name^="${name}["], textarea[name^="${name}["]`;
      document.querySelectorAll(selector).forEach((el) => {
        if (!el.getAttribute('placeholder')) el.setAttribute('placeholder', map[name]);
      });
    });
  };

  apply();
  const observer = new MutationObserver(() => apply());
  observer.observe(document.body, { childList: true, subtree: true });
  setInterval(apply, 1500);
}

function initWizardErrorFocus() {
  if (!document.body || !document.body.classList.contains('pkp_page_submission')) return;

  let scheduled = false;
  const getDialog = () =>
    document.querySelector('.DialogContent[role="dialog"][data-state="open"]') ||
    document.querySelector('.DialogContent[role="dialog"]');

  const getMessage = () => {
    const lang = (document.documentElement.lang || '').toLowerCase();
    if (lang.startsWith('id')) return 'Periksa kembali field bertanda merah sebelum melanjutkan.';
    return 'Please fix the highlighted fields before continuing.';
  };

  const syncErrorNotice = () => {
    const dialog = getDialog();
    const root = dialog || document;
    const hasError = Boolean(root.querySelector('.pkpFieldError, .pkpFormField__control [aria-invalid="true"], .pkpFormField--hasError'));
    const footer = root.querySelector('.pkpFormPage__footer');
    let notice = root.querySelector('[data-ay-form-error-notice]');
    if (!hasError) {
      if (notice) notice.remove();
      return;
    }
    if (!footer) return;
    if (!notice) {
      notice = document.createElement('p');
      notice.setAttribute('data-ay-form-error-notice', '1');
      notice.setAttribute('role', 'status');
      notice.setAttribute('aria-live', 'polite');
      notice.className = 'ay-form-error-notice';
      footer.insertBefore(notice, footer.firstChild);
    }
    notice.textContent = getMessage();
  };

  const scrollToError = () => {
    scheduled = false;
    const dialog = getDialog();
    const root = dialog || document;
    const errorNode = root.querySelector(
      '.pkpFormField--hasError .pkpFormField__control input, .pkpFormField--hasError .pkpFormField__control select, .pkpFormField--hasError .pkpFormField__control textarea, .pkpFormField__control [aria-invalid="true"], .pkpFieldError'
    );
    syncErrorNotice();
    if (!errorNode) return;

    const target =
      errorNode.closest('.pkpFormField')?.querySelector('input, select, textarea, [tabindex]:not([tabindex="-1"])') ||
      errorNode;
    const container =
      target.closest('.pkp-modal-scroll-container') ||
      dialog?.querySelector('.pkp-modal-scroll-container');

    if (container && container.getBoundingClientRect) {
      const cRect = container.getBoundingClientRect();
      const tRect = target.getBoundingClientRect();
      const topOffset = tRect.top - cRect.top;
      const bottomOffset = tRect.bottom - cRect.bottom;
      if (topOffset < 24 || bottomOffset > -24) {
        container.scrollTo({ top: container.scrollTop + topOffset - 24, behavior: 'smooth' });
      }
    } else if (target.scrollIntoView) {
      target.scrollIntoView({ block: 'center', behavior: 'smooth' });
    }

    if (typeof target.focus === 'function') {
      try {
        target.focus({ preventScroll: true });
      } catch (e) {
        target.focus();
      }
    }
  };

  const schedule = () => {
    if (scheduled) return;
    scheduled = true;
    requestAnimationFrame(() => setTimeout(() => { scrollToError(); syncErrorNotice(); }, 60));
  };

  const observer = new MutationObserver((mutations) => {
    for (const mutation of mutations) {
      if (mutation.type === 'childList') {
        for (const node of mutation.addedNodes) {
          if (!(node instanceof HTMLElement)) continue;
          if (node.matches('.pkpFieldError, .pkpFormErrors, .pkpFormField--hasError') || node.querySelector('.pkpFieldError, .pkpFormErrors, .pkpFormField--hasError')) {
            schedule();
            return;
          }
        }
      } else if (mutation.type === 'attributes') {
        const el = mutation.target;
        if (!(el instanceof HTMLElement)) continue;
        if (mutation.attributeName === 'aria-invalid' && el.getAttribute('aria-invalid') === 'true') {
          schedule();
          return;
        }
        if (mutation.attributeName === 'class' && el.classList.contains('pkpFormField--hasError')) {
          schedule();
          return;
        }
      }
    }
  });

  observer.observe(document.body, {
    childList: true,
    subtree: true,
    attributes: true,
    attributeFilter: ['aria-invalid', 'class'],
  });

  document.addEventListener('click', (event) => {
    const target = event.target instanceof Element ? event.target.closest('button, [role="button"]') : null;
    if (!target) return;
    const label = (target.textContent || '').trim().toLowerCase();
    if (!label) return;
    if (['simpan', 'save', 'submit', 'lanjutkan', 'continue'].some((term) => label.includes(term))) {
      schedule();
      setTimeout(() => { scrollToError(); syncErrorNotice(); }, 250);
      setTimeout(syncErrorNotice, 900);
    }
  }, true);

  setInterval(syncErrorNotice, 1200);
}

function initThemeBackend() {
  initWizardErrorFocus();
  initThemeOptionPlaceholders();
}

if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', initThemeBackend);
else initThemeBackend();
