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
- **Dynamic Icon Detection**: Uses `sprite_icon` for menu items that declare an `:icon`, and falls back to legacy `icon-*` classes for plugin items that only define one
- **Configurable Grouping**: Reassign any admin menu item to a group via a simple text setting
- **Live Search Filter**: Instant client-side filtering with optional `/` keyboard shortcut
- **Live Counts**: Optional count badges on Projects, Users, Groups, and Plugins
- **Theme-Aware**: Auto (follows OS and dark Redmine themes), Light, and Dark modes via CSS variables
- **Plugins Page Search & Sort**: Live search bar, `Default` / `Name` / `Author` sort, `Configurable only` filter, and live count on `/admin/plugins`
- **Accessible**: `role="search"` landmarks and `aria-live` result announcements
- **Validated Settings**: Enum values are coerced server-side, so invalid stored values never break rendering
- **Fully Localised**: All user-facing text is provided through `config/locales/en.yml`
- **Zero Core Edits**: Pure plugin view override — safe for Redmine upgrades

## Installation
1. Clone into your Redmine `plugins/` directory:
   ```bash
   git clone https://github.com/Arean82/redmine_admin_cards.git plugins/redmine_admin_cards
   ```
2. Restart Redmine.
3. Open **Administration** (`/admin`).

## Configuration
Go to **Administration > Plugins > Redmine Admin Cards > Configure**:
- **View Mode**: `Grouped Card Grid` (default), `Flat Card Grid`, or `Redmine Default List`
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
- Stylesheet: `assets/stylesheets/admin_cards.css`
- Scripts: `assets/javascripts/admin_cards.js`, `assets/javascripts/admin_plugins.js`, `assets/javascripts/admin_settings.js`
- Tests: `test/functional/admin_cards_test.rb`, `test/unit/config_test.rb` — run with `bundle exec rake redmine:plugins:test NAME=redmine_admin_cards`

## Compatibility
| Redmine | Supported |
|---|---|
| 6.0+ | ✅ |

## License
MIT License — see [LICENSE](LICENSE).

## Changelog
See [CHANGELOG.md](CHANGELOG.md).

## Author
Arean Narrayan ([@Arean82](https://github.com/Arean82))
