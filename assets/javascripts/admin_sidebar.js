(function () {
  var STORAGE_KEY = 'redmine_admin_cards_sidebar_state';

  function loadState() {
    try {
      return JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}');
    } catch (e) {
      return {};
    }
  }

  function saveState(state) {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch (e) {
      // Ignore storage quota or privacy mode errors
    }
  }

  function initSidebar() {
    var root = document.querySelector('.admin-sidebar-grouped');
    if (!root) return;

    var groups = Array.prototype.slice.call(root.querySelectorAll('details.admin-sidebar-group'));
    var state = loadState();

    groups.forEach(function (details) {
      var groupKey = details.getAttribute('data-group');
      var hasActive = details.getAttribute('data-has-active') === '1';

      if (hasActive) {
        details.open = true;
      } else if (Object.prototype.hasOwnProperty.call(state, groupKey)) {
        details.open = Boolean(state[groupKey]);
      }

      details.addEventListener('toggle', function () {
        var current = loadState();
        current[groupKey] = details.open;
        saveState(current);
      });
    });

    var filterInput = document.getElementById('admin-sidebar-filter');
    if (!filterInput) return;

    filterInput.addEventListener('input', function () {
      var query = filterInput.value.trim().toLowerCase();

      groups.forEach(function (details) {
        var items = Array.prototype.slice.call(details.querySelectorAll('li'));
        var visibleCount = 0;

        items.forEach(function (li) {
          var label = (li.textContent || '').toLowerCase();
          var matches = query === '' || label.indexOf(query) !== -1;
          li.style.display = matches ? '' : 'none';
          if (matches) visibleCount += 1;
        });

        details.style.display = visibleCount > 0 ? '' : 'none';
        if (query !== '' && visibleCount > 0) {
          details.open = true;
        }
      });
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initSidebar);
  } else {
    initSidebar();
  }
})();
