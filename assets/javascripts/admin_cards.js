(function () {
  'use strict';

  function init() {
    var root = document.querySelector('.admin-cards-root');
    if (!root) return;

    var input = root.querySelector('#admin-cards-filter');
    var container = root.querySelector('#admin-cards-container');
    var empty = root.querySelector('#admin-cards-empty');
    if (!input || !container) return;

    input.addEventListener('input', function () {
      var query = this.value.trim().toLowerCase();
      var sections = container.querySelectorAll('.admin-cards-section');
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
    });

    if (root.getAttribute('data-shortcut') === '1') {
      document.addEventListener('keydown', function (event) {
        if (event.key !== '/') return;
        var active = document.activeElement;
        if (active === input) return;

        var tag = active ? active.tagName : '';
        if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT') return;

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
