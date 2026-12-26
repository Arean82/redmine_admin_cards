# Release Notes

## 1.2.0

### Highlights

- **Sidebar Mode** setting (`Default` / `Grouped`) for the right-hand Administration panel (`#admin-menu`), with a **Collapsible Sidebar Groups** toggle (`<details>`/`<summary>`, `localStorage` state, and active-group auto-expand), live filter, dark-theme variables, and custom group support.
- Added English, German, and French translations for the Sidebar Mode setting.

### Fixes and tests

- Resolved `Proc` and `Symbol` menu URLs in `app/views/admin/_menu.html.erb` before passing them to `render_single_menu_node`.
- Added unit and functional tests covering `Config.sidebar_mode` and the grouped sidebar partial (run in CI).

## 1.0.0

First tagged release of Redmine Admin Cards.

### Highlights

- **Grouped card grid** for `/admin`, replacing the plain administration list.
- **Flat card grid** and **Redmine Default List** view modes.
- **Live search** with an optional `/` shortcut, a live result count and a dedicated "no results" message.
- **Live counts** (optional) for Projects, Users, Groups and Plugins.
- **Plugins page search and sort** on `/admin/plugins`, including `Default` / `Name` / `Author` sorting and a `Configurable only` filter.
- **Theme modes**: Auto (follows the OS and dark Redmine themes), Light and Dark.
- **Configurable grouping** through a `Group overrides` setting.
- **Icon support across versions**: `sprite_icon` for items that declare one; the legacy `icon-*` raster classes on Redmine 6; sprite mapping on Redmine 7+.

### Fixes and hardening

- Nested and virtual admin menu items are flattened instead of being dropped.
- Group overrides are parsed once per setting value.
- Symbol menu URLs no longer use a broad `rescue`.
- The `/` shortcut no longer triggers inside content-editable fields.
- Hover animation honours `prefers-reduced-motion`.
- The default view restores Redmine's `#admin-index` wrapper.
- German and French translations added.

### Compatibility

- Redmine 6.0 or newer.
- Ruby 3.3 or newer.

### Upgrade notes

No database migrations and no core file changes. Restart Redmine after installing or updating the plugin.
