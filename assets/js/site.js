/* Progressive enhancement: content stays readable if this script cannot run. */
(function () {
  'use strict';

  const emailLink = document.querySelector('[data-email-user][data-email-domain]');
  if (emailLink) {
    emailLink.addEventListener('click', function (event) {
      event.preventDefault();
      // This deters only basic address harvesters; it is not access control.
      window.location.href = 'mailto:' + emailLink.dataset.emailUser + '@' + emailLink.dataset.emailDomain;
    });
  }

  const disclosures = [];
  document.querySelectorAll('.abstract-toggle, .cv-detail-toggle').forEach(function (button) {
    const content = document.getElementById(button.getAttribute('aria-controls'));
    if (!content) return;

    function refresh() {
      button.hidden = !content.classList.contains('expanded') && content.scrollHeight <= content.clientHeight + 1;
    }

    button.addEventListener('click', function () {
      const expanded = button.getAttribute('aria-expanded') !== 'true';
      content.classList.toggle('expanded', expanded);
      button.setAttribute('aria-expanded', String(expanded));
      button.textContent = expanded ? 'Show less' : 'Show more';
      button.setAttribute('aria-label', button.textContent + ': ' + button.dataset.disclosureLabel);
      refresh();
    });

    // Apply clipping only after its working expansion control is installed.
    content.classList.add('is-collapsible');
    disclosures.push({ content: content, refresh: refresh });
    refresh();
  });

  function refreshDisclosures() {
    disclosures.forEach(function (disclosure) { disclosure.refresh(); });
  }

  window.addEventListener('resize', refreshDisclosures);
  window.addEventListener('load', refreshDisclosures);
  document.addEventListener('mathjax-ready', refreshDisclosures);
  if (document.fonts && document.fonts.ready) {
    document.fonts.ready.then(refreshDisclosures);
  }
  if ('ResizeObserver' in window) {
    const observer = new ResizeObserver(refreshDisclosures);
    disclosures.forEach(function (disclosure) { observer.observe(disclosure.content); });
  }
}());
