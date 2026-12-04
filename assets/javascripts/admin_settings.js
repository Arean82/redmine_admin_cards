(function () {
  'use strict';

  function init() {
    var mode = document.getElementById('settings_view_mode');
    if (!mode) return;

    var ids = ['settings_show_counts', 'settings_search_shortcut', 'settings_theme_mode'];

    function syncState() {
      var isDefault = mode.value === 'default';
      for (var i = 0; i < ids.length; i++) {
        var element = document.getElementById(ids[i]);
        if (!element) continue;
        var wrapper = element.parentElement;
        if (!wrapper) continue;
        if (isDefault) {
          wrapper.classList.add('admin-cards-dimmed');
        } else {
          wrapper.classList.remove('admin-cards-dimmed');
        }
      }
    }

    mode.addEventListener('change', syncState);
    syncState();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
