(function () {
  'use strict';

  function init() {
    var mode = document.getElementById('settings_view_mode');
    if (!mode) return;

    // These settings only affect the card grid, so they are irrelevant when
    // the default Redmine list is selected.
    var cardOnlyIds = ['settings_show_counts', 'settings_search_shortcut'];
    // The theme also drives the plugins toolbar, so it stays relevant in
    // default mode while that toolbar is enabled.
    var themeMode = document.getElementById('settings_theme_mode');
    var pluginsToolbar = document.getElementById('settings_plugins_toolbar');

    function dim(element, dimmed) {
      if (!element || !element.parentElement) return;
      element.parentElement.classList.toggle('admin-cards-dimmed', dimmed);
    }

    function syncState() {
      var isDefault = mode.value === 'default';
      var toolbarEnabled = pluginsToolbar ? pluginsToolbar.checked : true;

      for (var i = 0; i < cardOnlyIds.length; i++) {
        dim(document.getElementById(cardOnlyIds[i]), isDefault);
      }
      dim(themeMode, isDefault && !toolbarEnabled);
    }

    mode.addEventListener('change', syncState);
    if (pluginsToolbar) pluginsToolbar.addEventListener('change', syncState);
    syncState();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
