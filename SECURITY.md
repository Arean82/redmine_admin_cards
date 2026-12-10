# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| 1.0.x | Yes |
| < 1.0 | No |

## Reporting a vulnerability

Please do **not** open a public issue for security problems.

Report privately through GitHub Security Advisories:

<https://github.com/Arean82/redmine_admin_cards/security/advisories/new>

Include, where possible:

- the affected version and Redmine version
- steps to reproduce
- the expected and observed behaviour
- any proof of concept

You will get an acknowledgement as soon as the report is reviewed. Please allow time to investigate and prepare a fix before any public disclosure.

## Scope

This plugin is a view override. It does not add routes, controllers, models, migrations or database tables, and it does not handle credentials.

Relevant security areas:

- output escaping in the administration card grid
- server-side coercion of plugin settings
- client-side rendering in `assets/javascripts/`

## Security practices

- User-facing output is escaped through ERB; the JavaScript writes text with `textContent`/`createTextNode`, not `innerHTML`.
- The `/` keyboard shortcut ignores form fields and content-editable regions.
- Plugin settings are validated server-side before use.
- No secrets, tokens or credentials are stored or logged by the plugin.
