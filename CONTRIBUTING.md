# Contributing

## Reporting issues

Open an issue with:

- Redmine version and Ruby version
- plugin version
- steps to reproduce
- expected and actual behaviour

For security issues, follow [SECURITY.md](SECURITY.md) instead of opening a public issue.

## Development setup

1. Install the plugin into a Redmine checkout:

   ```bash
   git clone https://github.com/Arean82/redmine_admin_cards.git plugins/redmine_admin_cards
   ```

2. Prepare the test database and run the plugin test suite from the Redmine root:

   ```bash
   bundle exec rake redmine:plugins:test NAME=redmine_admin_cards
   ```

3. Run the linter from the plugin directory:

   ```bash
   rubocop
   ```

CI runs both against Redmine 6.0-stable; see [.github/workflows/ci.yml](.github/workflows/ci.yml).

## Guidelines

- Keep the plugin a pure view override: no core edits and no new routes or tables unless agreed first.
- Keep user-facing text in `config/locales/`. English, German and French are maintained.
- Escape output through ERB and write DOM text with `textContent`/`createTextNode`.
- Add or update tests for behaviour you change.
- Keep the "Redmine Default List" markup in sync with Redmine core's `app/views/admin/index.html.erb`.

## Pull requests

- Keep changes focused and describe the problem being solved.
- Make sure `rubocop` passes and the plugin tests pass.
- Update `CHANGELOG.md` and, for a release, `RELEASE_NOTES.md`.
