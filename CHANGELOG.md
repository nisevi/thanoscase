# Changelog

## 0.1.0 - 2026-12-17

### Changed
- Require Ruby 3.3 or newer (Ruby 2.7 is end of life).
- Move development dependencies to the Gemfile and update them (RSpec 3.13, RuboCop 1.93, SimpleCov 1.3).
- Ship only `lib/`, `README.md`, `LICENSE`, `CHANGELOG.md` and `SECURITY.md` in the gem.
- Add gem metadata and require MFA for publishing.
- README: fix the in-place example to avoid the Ruby 3.4+ chilled string warning; document frozen strings, multibyte strings and seeding with `srand`.

### Added
- GitHub Actions CI on Ruby 3.3, 3.4 and 4.0 (plus Ruby head as an early warning), RuboCop and `gem build`.
- Dependency audit with `bundle-audit` and CodeQL analysis (Ruby and Actions), with every action pinned to a commit SHA.
- Dependabot for Bundler and GitHub Actions, with auto-merge once CI passes.
- `SECURITY.md` with private vulnerability reporting.
- Specs for `#thanoscase!`, empty, single-character, frozen and multibyte strings; 100% line and branch coverage enforced.
- `Rakefile` with `spec`, `rubocop` and release tasks.

## 0.0.3

- Initial public version.
