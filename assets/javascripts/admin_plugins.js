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
    var config = document.getElementById('ac-plugins-toolbar');
    if (!config) return;

    var table = document.querySelector('#content table.list.plugins');
    if (!table) return;

    var tbody = table.querySelector('tbody');
    if (!tbody) return;

    var rows = Array.prototype.slice.call(tbody.querySelectorAll('tr'));
    rows.forEach(function (row, index) {
      row.dataset.acIdx = String(index);
      var nameElement = row.querySelector('td.name span.name, td.name strong, td.name');
      var authorElement = row.querySelector('td.author');
      row.dataset.acName = (nameElement ? nameElement.textContent : '').trim().toLowerCase();
      row.dataset.acAuthor = (authorElement ? authorElement.textContent : '').trim().toLowerCase();
      row.dataset.acText = (row.textContent || '').trim().toLowerCase();
      row.dataset.acConfigurable = row.querySelector('td.configure a') ? '1' : '0';
    });

    var bar = document.createElement('div');
    bar.className = 'ac-plugins-bar';
    bar.setAttribute('data-theme', config.getAttribute('data-theme') || 'auto');
    bar.setAttribute('data-redmine-theme', config.getAttribute('data-redmine-theme') || '');

    var searchWrap = document.createElement('div');
    searchWrap.className = 'ac-plugins-search-wrap';
    searchWrap.setAttribute('role', 'search');

    var search = document.createElement('input');
    search.type = 'search';
    search.id = 'ac-plugins-search';
    search.className = 'ac-plugins-search';
    search.placeholder = config.getAttribute('data-search-placeholder');
    search.setAttribute('aria-label', config.getAttribute('data-search-placeholder'));
    searchWrap.appendChild(search);

    var count = document.createElement('span');
    count.id = 'ac-plugins-count';
    count.className = 'ac-plugins-count';
    count.setAttribute('aria-live', 'polite');
    searchWrap.appendChild(count);

    var controls = document.createElement('div');
    controls.className = 'ac-plugins-controls';

    var sortTitle = document.createElement('strong');
    sortTitle.textContent = config.getAttribute('data-sort-label');
    controls.appendChild(sortTitle);

    function addRadio(value, text, checked) {
      var label = document.createElement('label');
      var input = document.createElement('input');
      input.type = 'radio';
      input.name = 'ac_plugin_sort';
      input.value = value;
      input.checked = checked;
      label.appendChild(input);
      label.appendChild(document.createTextNode(' ' + text));
      controls.appendChild(label);
    }

    addRadio('default', config.getAttribute('data-sort-default'), true);
    addRadio('name', config.getAttribute('data-sort-name'), false);
    addRadio('author', config.getAttribute('data-sort-author'), false);

    var configurableLabel = document.createElement('label');
    configurableLabel.className = 'ac-plugins-configurable-label';
    var configurableCheck = document.createElement('input');
    configurableCheck.type = 'checkbox';
    configurableCheck.id = 'ac-plugins-configurable';
    configurableLabel.appendChild(configurableCheck);
    configurableLabel.appendChild(document.createTextNode(' ' + config.getAttribute('data-configurable')));
    controls.appendChild(configurableLabel);

    bar.appendChild(searchWrap);
    bar.appendChild(controls);

    var autoscroll = table.closest('.autoscroll');
    var anchor = autoscroll || table;
    anchor.parentNode.insertBefore(bar, anchor);

    var sortRadios = bar.querySelectorAll('input[name="ac_plugin_sort"]');
    var showingTemplate = config.getAttribute('data-showing-template');

    function applyFilterAndSort() {
      var query = (search.value || '').trim().toLowerCase();
      var onlyConfigurable = configurableCheck.checked;
      var sortBy = 'default';

      for (var i = 0; i < sortRadios.length; i++) {
        if (sortRadios[i].checked) {
          sortBy = sortRadios[i].value;
          break;
        }
      }

      var sorted = rows.slice().sort(function (a, b) {
        if (sortBy === 'name') return a.dataset.acName.localeCompare(b.dataset.acName);
        if (sortBy === 'author') return a.dataset.acAuthor.localeCompare(b.dataset.acAuthor);
        return Number(a.dataset.acIdx) - Number(b.dataset.acIdx);
      });

      var visible = 0;
      sorted.forEach(function (row) {
        var matchQuery = !query || row.dataset.acText.indexOf(query) !== -1;
        var matchConfig = !onlyConfigurable || row.dataset.acConfigurable === '1';
        var show = matchQuery && matchConfig;
        row.style.display = show ? '' : 'none';
        if (show) visible++;
        tbody.appendChild(row);
      });

      count.textContent = format(showingTemplate, {visible: visible, total: rows.length});
    }

    search.addEventListener('input', applyFilterAndSort);
    configurableCheck.addEventListener('change', applyFilterAndSort);
    for (var j = 0; j < sortRadios.length; j++) {
      sortRadios[j].addEventListener('change', applyFilterAndSort);
    }
    applyFilterAndSort();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
