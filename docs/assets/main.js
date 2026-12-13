/* Kirimly landing — interaksi tanpa dependensi */
(function () {
  'use strict';

  var header = document.querySelector('[data-header]');
  var toggle = document.querySelector('[data-nav-toggle]');
  var nav = document.querySelector('[data-nav]');
  var label = toggle && toggle.querySelector('.nav-label');

  function onScroll() {
    if (!header) return;
    header.classList.toggle('is-scrolled', window.scrollY > 8);
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  function closeNav() {
    if (!toggle || !nav) return;
    toggle.setAttribute('aria-expanded', 'false');
    nav.classList.remove('is-open');
    if (label) label.textContent = 'Buka menu';
  }

  if (toggle && nav) {
    toggle.addEventListener('click', function () {
      var open = toggle.getAttribute('aria-expanded') === 'true';
      toggle.setAttribute('aria-expanded', String(!open));
      nav.classList.toggle('is-open', !open);
      if (label) label.textContent = open ? 'Buka menu' : 'Tutup menu';
    });

    nav.addEventListener('click', function (e) {
      if (e.target.tagName === 'A') closeNav();
    });

    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && nav.classList.contains('is-open')) {
        closeNav();
        toggle.focus();
      }
    });
  }

  // Galeri: tab mengganti gambar + keterangan
  var tabs = Array.prototype.slice.call(document.querySelectorAll('[data-tab]'));
  var shot = document.querySelector('[data-shot]');
  var noteTitle = document.querySelector('[data-note-title]');
  var noteText = document.querySelector('[data-note-text]');

  tabs.forEach(function (tab) {
    tab.addEventListener('click', function () {
      tabs.forEach(function (other) { other.setAttribute('aria-selected', 'false'); });
      tab.setAttribute('aria-selected', 'true');
      if (shot) {
        var src = tab.getAttribute('data-src');
        var alt = tab.getAttribute('data-alt');
        if (src) shot.setAttribute('src', src);
        if (alt) shot.setAttribute('alt', alt);
      }
      if (noteTitle) noteTitle.textContent = tab.getAttribute('data-title') || '';
      if (noteText) noteText.textContent = tab.getAttribute('data-desc') || '';
    });
  });

  // FAQ: satu terbuka di layar kecil
  var items = Array.prototype.slice.call(document.querySelectorAll('.faq-list details'));
  items.forEach(function (item) {
    item.addEventListener('toggle', function () {
      if (!item.open) return;
      if (window.matchMedia('(max-width: 767px)').matches) {
        items.forEach(function (other) { if (other !== item) other.open = false; });
      }
    });
  });
})();
