# Redmine Admin Cards

[![Redmine](https://img.shields.io/badge/Redmine-6.0%2B-b32024?logo=redmine&logoColor=white)](https://www.redmine.org/)
[![Ruby](https://img.shields.io/badge/Ruby-3.3%2B-cc342d?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Replaces Redmine's default plain Administration index list (`/admin`) with a modern, responsive, configurable card-grid layout.

## Requirements
- Redmine **6.0 or newer** (Propshaft asset pipeline)
- Ruby 3.3 or newer

## Features
- **3 View Modes**: Grouped Card Grid (Core / Configuration / Plugins / System), Flat Card Grid, or Redmine Default List
- **Dynamic Icon Detection**: Uses `sprite_icon` for menu items that declare an `:icon`; on Redmine 6 it falls back to legacy `icon-*` classes, and on Redmine 7+ it maps those classes to the SVG sprite so no card is left without an icon
- **Configurable Grouping**: Reassign any admin menu item to a group via a simple text setting
- **Live Search Filter**: Instant client-side filtering with optional `/` keyboard shortcut, a live result count and a dedicated "no results" message
- **Live Counts**: Optional count badges on Projects, Users, Groups, and Plugins
- **Theme-Aware**: Auto (follows OS and dark Redmine themes), Light, and Dark modes via CSS variables
- **Plugins Page Search & Sort**: Live search bar, `Default` / `Name` / `Author` sort, `Configurable only` filter, and live count on `/admin/plugins`
- **Accessible**: `role="search"` landmarks, `aria-live` result announcements and honours `prefers-reduced-motion`
- **Validated Settings**: Enum values are coerced server-side, so invalid stored values never break rendering
- **Localised**: English, German and French (`config/locales/`)
- **Zero Core Edits**: Pure plugin view override — safe for Redmine upgrades

## Installation
1. Clone into your Redmine `plugins/` directory:
   ```bash
   cd $REDMINE_HOME     # your Redmine home directory (or cd /path/to/redmine )
   git clone https://github.com/Arean82/redmine_admin_cards.git plugins/redmine_admin_cards
   ```
2. Restart Redmine.
3. Open **Administration** (`/admin`).

## Configuration
Go to **Administration > Plugins > Redmine Admin Cards > Configure**:
- **View Mode**: `Grouped Card Grid` (default), `Flat Card Grid`, or `Redmine Default List`
- **Sidebar Mode**: `Default` (standard list) or `Grouped` (Core / Configuration / Plugins / System in the right-hand Administration panel)
- **Collapsible Sidebar Groups**: Toggle collapsible `<details>`/`<summary>` groups (with `localStorage` state and active-group auto-expand) when `Sidebar Mode` is `Grouped`
- **Show Live Counts**: Toggle count badges on key cards
- **Enable "/" Keyboard Shortcut**: Press `/` to focus the search bar
- **Theme Mode**: `Auto (Follow System)`, `Light`, or `Dark`
- **Enable Plugins Page Search & Sort**: Toggle the search/sort toolbar on `/admin/plugins`
- **Group overrides**: One rule per line, `menu_item group`, where group is one of `core`, `configuration`, `plugins`, `system`. Example:
  ```
  webhooks core
  custom_tables configuration
  ```
  Rules take precedence over the built-in defaults; malformed lines and unknown groups are ignored.

## Development
- Configuration/validation: `lib/redmine_admin_cards/config.rb`
- Icon resolution (legacy Redmine 6 classes and Redmine 7+ sprite): `lib/redmine_admin_cards/icons.rb`
- Stylesheet: `assets/stylesheets/admin_cards.css`
- Scripts: `assets/javascripts/admin_cards.js`, `assets/javascripts/admin_plugins.js`, `assets/javascripts/admin_settings.js`
- Tests: `test/functional/admin_cards_test.rb`, `test/unit/config_test.rb`, `test/unit/icons_test.rb` — run with `bundle exec rake redmine:plugins:test NAME=redmine_admin_cards`
- CI: `.github/workflows/ci.yml` runs RuboCop and the plugin test suite against Redmine 6.0-stable

The "Redmine Default List" view mode intentionally mirrors `app/views/admin/index.html.erb` from Redmine core. When upgrading Redmine, compare that file and keep the mirrored markup in sync.

## Compatibility
| Redmine | Supported |
|---|---|
| 6.0+ | ✅ |

## License
MIT License — see [LICENSE](LICENSE).

## Changelog
See [CHANGELOG.md](CHANGELOG.md).

## Release notes
See [RELEASE_NOTES.md](RELEASE_NOTES.md).

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security
See [SECURITY.md](SECURITY.md).

## Author
Arean Narrayan ([@Arean82](https://github.com/Arean82))
