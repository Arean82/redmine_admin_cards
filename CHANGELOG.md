# Changelog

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
