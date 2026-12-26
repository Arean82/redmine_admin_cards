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
    var sidebarMode = document.getElementById('settings_sidebar_mode');
    var sidebarCollapsible = document.getElementById('settings_sidebar_collapsible');

    function dim(element, dimmed) {
      if (!element || !element.parentElement) return;
      element.parentElement.classList.toggle('admin-cards-dimmed', dimmed);
    }

    function syncState() {
      var isDefault = mode.value === 'default';
      var toolbarEnabled = pluginsToolbar ? pluginsToolbar.checked : true;
      var sidebarDefault = sidebarMode ? sidebarMode.value === 'default' : true;

      for (var i = 0; i < cardOnlyIds.length; i++) {
        dim(document.getElementById(cardOnlyIds[i]), isDefault);
      }
      dim(themeMode, isDefault && !toolbarEnabled);
      dim(sidebarCollapsible, sidebarDefault);
    }

    mode.addEventListener('change', syncState);
    if (pluginsToolbar) pluginsToolbar.addEventListener('change', syncState);
    if (sidebarMode) sidebarMode.addEventListener('change', syncState);
    syncState();

    var overridesArea = document.getElementById('settings_group_overrides');
    var pickerSelects = document.querySelectorAll('.ac-picker-select');
    if (overridesArea && pickerSelects.length > 0) {
      Array.prototype.forEach.call(pickerSelects, function (select) {
        select.addEventListener('change', function () {
          var itemName = select.getAttribute('data-item-name');
          var newGroup = select.value;
          var lines = overridesArea.value.split('\n');
          var updated = [];
          var found = false;

          for (var j = 0; j < lines.length; j++) {
            var line = lines[j];
            var trimmed = line.trim();
            if (trimmed !== '' && trimmed.charAt(0) !== '#') {
              var parts = trimmed.split(' ').filter(function (p) { return p !== ''; });
              if (parts.length >= 2 && parts[0] === itemName) {
                updated.push(itemName + ' ' + newGroup);
                found = true;
                continue;
              }
            }
            if (trimmed !== '') updated.push(line);
          }

          if (!found) {
            updated.push(itemName + ' ' + newGroup);
          }
          overridesArea.value = updated.join('\n');
        });
      });
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
