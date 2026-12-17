# Security Policy

## Supported versions

Only the latest release of `thanoscase` receives security fixes.

| Version | Supported |
| ------- | --------- |
| 0.1.x   | Yes       |
| < 0.1   | No        |

## Reporting a vulnerability

Please **do not open a public issue** for security problems.

Report it privately through GitHub instead:
[Report a vulnerability](https://github.com/nisevi/thanoscase/security/advisories/new).

Include a description of the issue, the affected version, and steps to
reproduce it if possible. You can expect an acknowledgement within 7 days.
Once a fix is released, the advisory will be published with credit to the
reporter, unless you prefer to stay anonymous.

## Dependencies

The gem has no runtime dependencies. Development dependencies are checked on
every push and pull request with `bundle-audit`, and kept up to date by
Dependabot. Dependabot pull requests, security updates included, are merged
automatically once CI passes. Code is analysed with CodeQL.
