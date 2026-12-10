(function () {
  'use strict';

  function format(template, values) {
    var output = String(template || '');
    for (var key in values) {
      if (Object.prototype.hasOwnProperty.call(values, key)) {
        output = output.split('%{' + key + '}').join(String(values[key]));
      }
    }
    return output;
  }

  function init() {
    var root = document.querySelector('.admin-cards-root');
    if (!root) return;

    var input = root.querySelector('#admin-cards-filter');
    var container = root.querySelector('#admin-cards-container');
    var empty = root.querySelector('#admin-cards-empty');
    var count = root.querySelector('#admin-cards-count');
    if (!input || !container) return;

    var sections = container.querySelectorAll('.admin-cards-section');
    var countTemplate = root.getAttribute('data-count-template') || '';
    var total = container.querySelectorAll('.admin-card').length;

    function applyFilter() {
      var query = input.value.trim().toLowerCase();
      var totalVisible = 0;

      for (var s = 0; s < sections.length; s++) {
        var cards = sections[s].querySelectorAll('.admin-card');
        var sectionVisible = 0;

        for (var i = 0; i < cards.length; i++) {
          var label = cards[i].getAttribute('data-label') || '';
          var match = !query || label.indexOf(query) !== -1;
          cards[i].style.display = match ? 'flex' : 'none';
          if (match) {
            sectionVisible++;
            totalVisible++;
          }
        }

        sections[s].style.display = sectionVisible === 0 ? 'none' : 'block';
      }

      if (empty) {
        empty.style.display = totalVisible === 0 ? 'block' : 'none';
      }
      if (count) {
        count.textContent = query ? format(countTemplate, {visible: totalVisible, total: total}) : '';
      }
    }

    input.addEventListener('input', applyFilter);
    applyFilter();

    if (root.getAttribute('data-shortcut') === '1') {
      document.addEventListener('keydown', function (event) {
        if (event.key !== '/') return;
        var active = document.activeElement;
        if (active === input) return;

        if (active && (active.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].indexOf(active.tagName) !== -1)) return;

        event.preventDefault();
        input.focus();
      });
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
