# Redmine Admin Cards

[![Redmine](https://img.shields.io/badge/Redmine-5.0%2B-b32024?logo=redmine&logoColor=white)](https://www.redmine.org/)
[![Ruby](https://img.shields.io/badge/Ruby-3.3%2B-cc342d?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Replaces Redmine's default plain Administration index list (`/admin`) with a modern, responsive, configurable card-grid layout.

## Features
- **3 View Modes**: Grouped Card Grid (Core / Configuration / Plugins / System), Flat Card Grid, or Redmine Default List
- **Dynamic Icon Detection**: Supports Redmine SVG sprites (core & plugin) as well as legacy CSS `icon-*` classes
- **Live Search Filter**: Instant client-side filtering with optional `/` keyboard shortcut
- **Live Counts**: Optional count badges on Projects, Users, Groups, and Plugins
- **Theme-Aware**: Auto (follows OS), Light, and Dark modes via CSS variables
- **Plugins Page Search & Sort**: Live search bar, `Default` / `Name` / `Author` sort, `Configurable only` filter, and live count on `/admin/plugins`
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

## License
MIT License — see [LICENSE](LICENSE).

## Changelog
See [CHANGELOG.md](CHANGELOG.md).

## Author
Arean Narrayan ([@Arean82](https://github.com/Arean82))
