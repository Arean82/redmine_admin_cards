# Changelog

## [1.2.0] - 2026-12-26
- Added **Sidebar Mode** setting (`Default` / `Grouped`) to group the right-hand Administration panel (`#admin-menu`) into Core, Configuration, Plugins, and System.
- Made sidebar groups collapsible (`<details>`/`<summary>`) with `localStorage` state persistence, active-group auto-expand, and a **Collapsible Sidebar Groups** toggle in settings.
- Added a compact live search filter (`#admin-sidebar-filter`) in the grouped sidebar.
- Added dark-theme CSS variables for `.admin-sidebar-grouped` and `.admin-sidebar-group-title`.
- Added a **Visual Group Picker** table in plugin settings synced with the `Group overrides` textarea.
- Added validation warnings for malformed lines in `Group overrides`.
- Added support for custom group names beyond `core`, `configuration`, `plugins`, and `system`.
- Extracted shared `RedmineAdminCards::Menu` helper with per-request caching, used by both `/admin` and `#admin-menu`.
- Resolved `Proc` and `Symbol` menu URLs cleanly in `RedmineAdminCards::Menu.resolve_url`.
- Added unit and functional tests for `sidebar_mode`, custom groups, invalid override reporting, and the grouped sidebar partial.
- Added English, German, and French translations for all new settings and labels.

## [Unreleased]
- Nested and virtual admin menu items are now flattened, so their children are rendered instead of being dropped.
- Icon fallback now branches by Redmine version: Redmine 6 keeps the legacy `icon-*` CSS classes, while Redmine 7+ maps them to the SVG sprite (falling back to the plugin sprite or a generic icon) so cards are never left without an icon.
- Removed the broad inline `rescue` when resolving symbol menu URLs.
- Group overrides are parsed once per setting value instead of once per menu item.
- The card search now shows a live result count, a dedicated "no results" message, and no longer hijacks `/` inside content-editable fields.
- Disabled the hover lift for users who prefer reduced motion.
- The "Redmine Default List" view now restores the `#admin-index` wrapper used by Redmine core.
- Dimming of the theme setting in "Redmine Default List" now accounts for the plugins toolbar, which still uses the theme.
- Added German and French translations.
- Added a GitHub Actions workflow running RuboCop and the plugin test suite.
- Added tests for nested menu items, group-override cache invalidation, icon resolution and the empty state.

## [1.1.1] - 2026-12-04
- Dropped Redmine 5.x support; the plugin now requires Redmine 6.0 or newer.
- Fixed administration grouping: LDAP Authentication, OAuth Applications, and Webhooks are no longer listed under "Plugins".
- Added a data-driven, configurable group map with a `Group overrides` setting (replaces the hardcoded category list).
- Restored the "load default configuration" prompt (`_no_data`) in all view modes.
- Removed double `box tabular settings` wrapper on the settings screen.
- Settings are no longer disabled when View Mode is "Redmine Default List", so `theme_mode` and toggles persist on save.
- Added server-side validation/coercion of enum settings (`view_mode`, `theme_mode`).
- Moved inline JavaScript/CSS into plugin assets and removed the JavaScript regex.
- Theme handling now follows OS dark mode and dark Redmine themes; the plugins toolbar shares the theme variables.
- Added `role="search"` landmarks and `aria-live` result announcements.
- Made the plugins toolbar theme-aware and inserted it outside the table scroll container.
- Added full i18n via `config/locales/en.yml`.
- Menu items are now filtered through `allowed?`.
- Added plugin `test/test_helper.rb`, functional tests, unit tests, `.rubocop.yml`, and a `config/routes.rb` stub.

## [1.1.0] - 2026-12-04
- Added live Search bar, Sort (`Default`, `Name`, `Author`), `Configurable only` filter, and live plugin count badge on `/admin/plugins`.
- Added **Enable Plugins Page Search & Sort** toggle in plugin settings.

## [1.0.0] - 2026-12-01
- Initial release: Grouped & Flat Card Grid modes for `/admin`, dynamic icon detection (Redmine 5/6/7), live search with `/` shortcut, live counts, and Auto/Light/Dark theme support.
