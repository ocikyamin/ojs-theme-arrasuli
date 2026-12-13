function initWizardErrorFocus() {
  if (!document.body || !document.body.classList.contains('pkp_page_submission')) return;

  let scheduled = false;
  const scrollToError = () => {
    scheduled = false;
    const dialog =
      document.querySelector('.DialogContent[role="dialog"][data-state="open"]') ||
      document.querySelector('.DialogContent[role="dialog"]');
    const root = dialog || document;
    const errorNode = root.querySelector(
      '.pkpFormField--hasError .pkpFormField__control input, .pkpFormField--hasError .pkpFormField__control select, .pkpFormField--hasError .pkpFormField__control textarea, .pkpFormField__control [aria-invalid="true"], .pkpFieldError'
    );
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
    requestAnimationFrame(() => setTimeout(scrollToError, 60));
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
      setTimeout(scrollToError, 250);
    }
  }, true);
}

if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', initWizardErrorFocus);
else initWizardErrorFocus();
