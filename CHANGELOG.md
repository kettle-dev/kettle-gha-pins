# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [0.3.29] - 2026-12-24

- TAG: [v0.3.29][0.3.29t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Added

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 17 project files since the last release:
  - configuration (2)
  - dependencies (12)
  - other (2)
  - workflows (1)

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Fixed

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

## [0.3.28] - 2026-12-15

- TAG: [v0.3.28][0.3.28t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/template: updated 10 project files since the last release:
  - dependencies (5)
  - documentation (2)
  - other (3)

### Fixed

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

## [0.3.27] - 2026-12-13

- TAG: [v0.3.27][0.3.27t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/template: updated 14 project files since the last release:
  - dependencies (8)
  - documentation (2)
  - other (4)

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Fixed

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

## [0.3.26] - 2026-12-12

- TAG: [v0.3.26][0.3.26t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 22 project files since the last release:
  - dependencies (15)
  - documentation (2)
  - other (2)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

## [0.3.25] - 2026-12-06

- TAG: [v0.3.25][0.3.25t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/template: updated 32 project files since the last release:
  - dependencies (10)
  - other (2)
  - workflows (20)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [0.3.24] - 2026-12-04

- TAG: [v0.3.24][0.3.24t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/template: updated 11 project files since the last release:
  - dependencies (9)
  - other (2)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [0.3.23] - 2026-12-04

- TAG: [v0.3.23][0.3.23t]
- COVERAGE: 96.23% -- 1098/1141 lines in 8 files
- BRANCH COVERAGE: 85.25% -- 445/522 branches in 8 files
- 25.89% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 34 project files since the last release:
  - code and tests (1)
  - configuration (1)
  - dependencies (12)
  - documentation (3)
  - other (9)
  - workflows (8)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.

- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false`) so macOS runner starvation does not turn the Current MRI badge red.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [0.3.22] - 2026-11-27

- TAG: [v0.3.22][0.3.22t]
- COVERAGE: 95.18% -- 1085/1140 lines in 8 files
- BRANCH COVERAGE: 84.10% -- 439/522 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/prepare: updated 18 project files since the last release:
  - dependencies (18)

- [kc] kettle-jem/template: updated 27 project files since the last release:
  - code and tests (1)
  - dependencies (14)
  - other (4)
  - workflows (8)

## [0.3.21] - 2026-11-08

- TAG: [v0.3.21][0.3.21t]
- COVERAGE: 95.18% -- 1085/1140 lines in 8 files
- BRANCH COVERAGE: 84.10% -- 439/522 branches in 8 files
- 25.89% documented

### Added

- --offline-fallback flag and KETTLE_GHA_PINS_OFFLINE_FALLBACK env switch: with --offline, fetch live from the GitHub API on a cache miss and populate the cache instead of failing with 'offline cache miss' (family pins runs no longer die on newly introduced actions)

## [0.3.20] - 2026-10-28

- TAG: [v0.3.20][0.3.20t]
- COVERAGE: 95.16% -- 1081/1136 lines in 8 files
- BRANCH COVERAGE: 83.65% -- 435/520 branches in 8 files
- 25.89% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 7 project files:
  - dependencies (2)
  - documentation (1)
  - other (2)
  - workflows (2)

## [0.3.19] - 2026-10-25

- TAG: [v0.3.19][0.3.19t]
- COVERAGE: 95.16% -- 1081/1136 lines in 8 files
- BRANCH COVERAGE: 83.65% -- 435/520 branches in 8 files
- 25.89% documented

### Changed

- [kc] ndjson-producer-stream: Emit kettle-gha-pins events through kettle-ndjson with the family-consumed type names and fields. Reject --events with --json to keep stdout a single unambiguous output format.

- [kc] kettle-jem/prepare: updated 21 project files:
  - dependencies (21)
- [kc] kettle-jem/template: updated 13 project files:
  - code and tests (1)
  - dependencies (2)
  - documentation (1)
  - other (2)
  - workflows (7)

## [0.3.18] - 2026-10-15

- TAG: [v0.3.18][0.3.18t]
- COVERAGE: 94.96% -- 1073/1130 lines in 8 files
- BRANCH COVERAGE: 83.53% -- 431/516 branches in 8 files
- 26.13% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 31 project files:
  - documentation (1)
  - other (1)
  - workflows (29)

## [0.3.17] - 2026-10-10

- TAG: [v0.3.17][0.3.17t]
- COVERAGE: 97.09% -- 1068/1100 lines in 8 files
- BRANCH COVERAGE: 85.66% -- 430/502 branches in 8 files
- 26.13% documented

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - dependencies (12)

- [kc] kettle-jem/template: updated 6 project files:
  - dependencies (1)
  - documentation (1)
  - other (2)
  - workflows (2)

## [0.3.16] - 2026-09-27

- TAG: [v0.3.16][0.3.16t]
- COVERAGE: 97.09% -- 1068/1100 lines in 8 files
- BRANCH COVERAGE: 85.66% -- 430/502 branches in 8 files
- 26.13% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 19 project files:
  - dependencies (19)
- [kc] kettle-jem/template: updated 34 project files:
  - code and tests (1)
  - dependencies (1)
  - other (2)
  - workflows (30)

### Fixed

- Workflow discovery canonicalizes Windows paths so 8.3 aliases match the same files consistently.

## [0.3.15] - 2026-09-14

- TAG: [v0.3.15][0.3.15t]
- COVERAGE: 97.09% -- 1067/1099 lines in 8 files
- BRANCH COVERAGE: 85.66% -- 430/502 branches in 8 files
- 26.13% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files:
  - dependencies (10)

- [kc] kettle-jem/template: updated 4 project files:
  - dependencies (3)
  - other (1)

## [0.3.14] - 2026-08-28

- TAG: [v0.3.14][0.3.14t]
- COVERAGE: 97.09% -- 1067/1099 lines in 8 files
- BRANCH COVERAGE: 85.66% -- 430/502 branches in 8 files
- 26.13% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 4 project files:
  - dependencies (1)
  - documentation (2)
  - other (1)

## [0.3.13] - 2026-08-15

- TAG: [v0.3.13][0.3.13t]
- COVERAGE: 97.09% -- 1067/1099 lines in 8 files
- BRANCH COVERAGE: 85.66% -- 430/502 branches in 8 files
- 26.13% documented

### Fixed

- Retry transient GitHub Action metadata failures and report API response details during strict pin reviews.

## [0.3.12] - 2026-08-12

- TAG: [v0.3.12][0.3.12t]
- COVERAGE: 97.00% -- 1033/1065 lines in 8 files
- BRANCH COVERAGE: 85.60% -- 416/486 branches in 8 files
- 25.93% documented

### Changed

- Prepare project for kettle-jem templates: updated 7 project files across dependencies (7).

- Apply kettle-jem templates: updated 7 project files across configuration (1), dependencies (1), documentation (1), other (4).

## [0.3.11] - 2026-08-10

- TAG: [v0.3.11][0.3.11t]
- COVERAGE: 97.00% -- 1033/1065 lines in 8 files
- BRANCH COVERAGE: 85.60% -- 416/486 branches in 8 files
- 25.93% documented

### Fixed

- Resolve large GitHub Actions annotated-tag inventories through a single Git exchange so stale cache reviews do not time out on repositories such as codecov/codecov-action.

- Replace refreshed GitHub Actions cache inventories instead of retaining obsolete versions and forcing repeated refreshes.

## [0.3.10] - 2026-08-09

- TAG: [v0.3.10][0.3.10t]
- COVERAGE: 98.08% -- 1022/1042 lines in 8 files
- BRANCH COVERAGE: 88.03% -- 412/468 branches in 8 files
- 26.17% documented

### Added

- Add JSON action inventory and cache review modes, strict offline pin resolution, and configurable action metadata TTL handling.

### Fixed

- Keep JSON action inventory and review parsing compatible with Ruby 2.5.

## [0.3.9] - 2026-08-05

- TAG: [v0.3.9][0.3.9t]
- COVERAGE: 98.36% -- 961/977 lines in 8 files
- BRANCH COVERAGE: 89.95% -- 394/438 branches in 8 files
- 25.71% documented

### Fixed

- Emit NDJSON progress events for family orchestration without replaying the full human report.

## [0.3.8] - 2026-08-05

- TAG: [v0.3.8][0.3.8t]
- COVERAGE: 98.34% -- 945/961 lines in 8 files
- BRANCH COVERAGE: 89.81% -- 388/432 branches in 8 files
- 25.71% documented

### Fixed

- Refresh cached GitHub Action release data when a newer release tag is detected.

## [0.3.7] - 2026-08-05

- TAG: [v0.3.7][0.3.7t]
- COVERAGE: 98.94% -- 931/941 lines in 8 files
- BRANCH COVERAGE: 90.87% -- 378/416 branches in 8 files
- 25.96% documented

## [0.3.6] - 2026-08-03

- TAG: [v0.3.6][0.3.6t]
- COVERAGE: 98.94% -- 935/945 lines in 8 files
- BRANCH COVERAGE: 90.91% -- 380/418 branches in 8 files
- 24.04% documented

### Fixed

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

## [0.3.5] - 2026-08-01

- TAG: [v0.3.5][0.3.5t]
- COVERAGE: 98.94% -- 935/945 lines in 8 files
- BRANCH COVERAGE: 90.91% -- 380/418 branches in 8 files
- 24.04% documented

### Changed

- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

## [0.3.4] - 2026-07-30

- TAG: [v0.3.4][0.3.4t]
- COVERAGE: 98.94% -- 935/945 lines in 8 files
- BRANCH COVERAGE: 90.91% -- 380/418 branches in 8 files
- 24.04% documented

### Added

### Fixed

- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260729-001 - Generated JRuby 9.4 workflows now use the
  legacy manual bundle install path, avoiding setup-time Bundler full-index
  failures against `gem.coop`.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.

## [0.3.3] - 2026-07-28

- TAG: [v0.3.3][0.3.3t]
- COVERAGE: 98.94% -- 935/945 lines in 8 files
- BRANCH COVERAGE: 90.91% -- 380/418 branches in 8 files
- 24.04% documented

### Fixed

- Version comment normalization now rewrites equivalent comments to a real
  action tag, preferring the most specific version spelling when both equivalent
  tags exist.
- Two-segment version comments like `v2.0` are now parsed when deciding whether
  an adjacent SHA-pin comment needs normalization.

## [0.3.2] - 2026-07-27

- TAG: [v0.3.2][0.3.2t]
- COVERAGE: 98.92% -- 915/925 lines in 8 files
- BRANCH COVERAGE: 90.93% -- 371/408 branches in 8 files
- 24.75% documented

### Added

- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.

- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

### Changed

- The `kettle-gha-pins` executable startup header is now shown only when
  `--verbose` is passed; `-v` and `--version` still print just the executable
  version and exit.

- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

### Fixed

- Two-segment GitHub Action releases like `v2.0` are now recognized as
  versioned action tags, so SHA pin updaters do not collapse them to evergreen
  major tags like `v2`.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.

- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.

## [0.3.1] - 2026-07-23

- TAG: [v0.3.1][0.3.1t]
- COVERAGE: 98.92% -- 915/925 lines in 8 files
- BRANCH COVERAGE: 90.93% -- 371/408 branches in 8 files
- 22.77% documented

### Changed

- The `kettle-gha-pins` executable now supports `-v` / `--version` and prints a
  standard startup header on normal runs.

### Fixed

- The `kettle-gha-pins` executable now uses normal `require` loading for its
  version file, avoiding stale RuboCop Gradual baselines for `require_relative`
  in shipped executables.

## [0.3.0] - 2026-07-23

- TAG: [v0.3.0][0.3.0t]
- COVERAGE: 98.92% -- 915/925 lines in 8 files
- BRANCH COVERAGE: 90.93% -- 371/408 branches in 8 files
- 22.77% documented

### Changed

- `kettle-gha-pins` now defaults `--upgrade` to `major`, making
  `kettle-gha-pins --check` fail for any unapplied GitHub Actions pin update
  unless callers choose a narrower upgrade level.
- `kettle-gha-pins --check` now supports `--cooldown-days` and
  `KETTLE_GHA_PINS_COOLDOWN_DAYS` so projects can warn on freshly released
  action version upgrades before enforcing them.

- Action-resolution progress now uses `tty-progressbar` multi-line bars so
  cached, live, and skipped counters no longer overwrite each other on TTYs.

### Fixed

- GitHub Actions pin cache writes now persist tag SHA refs from release version
  metadata, so repeated runs can reuse cached action resolution instead of
  rechecking freshly cached actions live.

## [0.2.1] - 2026-07-22

- TAG: [v0.2.1][0.2.1t]
- COVERAGE: 99.08% -- 858/866 lines in 8 files
- BRANCH COVERAGE: 92.11% -- 350/380 branches in 8 files
- 22.22% documented

### Fixed

- Lowered the generated gemspec Ruby requirement to `>= 2.4.0` to match
  `kettle-dev`, restored Ruby 2.4-compatible runtime syntax, and explicitly
  required the `set` stdlib used by the CLI.
- Made CLI line rewrites tolerate Psych scalar column differences across Ruby
  versions.

## [0.2.0] - 2026-07-22

- TAG: [v0.2.0][0.2.0t]
- COVERAGE: 99.07% -- 849/857 lines in 8 files
- BRANCH COVERAGE: 92.55% -- 348/376 branches in 8 files
- 22.22% documented

### Added

- Added the shared `PersistentActionCache`, `GitHubClient`, and action ref
  resolver API so GitHub Actions pin tools can reuse cache, network, and upgrade
  planning behavior without shelling out to each other.
- Added the `kettle-gha-pins` executable for scanning standard GitHub Actions
  workflow YAML files and updating action refs to immutable SHAs.

## [0.1.0] - 2026-07-22

- TAG: [v0.1.0][0.1.0t]
- COVERAGE: 97.65% -- 83/85 lines in 3 files
- BRANCH COVERAGE: 88.89% -- 24/27 branches in 3 files
- 20.83% documented
- Initial release

### Added

- Added `Kettle::Gha::Pins::VersionRubric` as the shared version parsing,
  canonicalization, and upgrade-target selection API for GitHub Actions pin
  maintenance.

### Changed

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.
- kettle-jem-template-20260720-002 - Generated development Gemfiles now use the
  released `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260720-003 - Generated StructuredMerge Git diff driver
  config now uses the installed `smorg-rb` Ruby driver name.
- kettle-jem-template-20260720-005 - Generated README Support & Community rows
  now include a RubyForum help badge.

[Unreleased]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.29...HEAD
[0.3.29]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.28...v0.3.29
[0.3.29t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.29
[0.3.28]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.27...v0.3.28
[0.3.28t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.28
[0.3.27]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.26...v0.3.27
[0.3.27t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.27
[0.3.26]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.25...v0.3.26
[0.3.26t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.26
[0.3.25]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.24...v0.3.25
[0.3.25t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.25
[0.3.24]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.23...v0.3.24
[0.3.24t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.24
[0.3.23]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.22...v0.3.23
[0.3.23t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.23
[0.3.22]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.21...v0.3.22
[0.3.22t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.22
[0.3.21]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.20...v0.3.21
[0.3.21t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.21
[0.3.20]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.19...v0.3.20
[0.3.20t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.20
[0.3.19]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.18...v0.3.19
[0.3.19t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.19
[0.3.18]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.17...v0.3.18
[0.3.18t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.18
[0.3.17]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.16...v0.3.17
[0.3.17t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.17
[0.3.16]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.15...v0.3.16
[0.3.16t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.16
[0.3.15]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.14...v0.3.15
[0.3.15t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.15
[0.3.14]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.13...v0.3.14
[0.3.14t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.14
[0.3.13]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.12...v0.3.13
[0.3.13t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.13
[0.3.12]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.11...v0.3.12
[0.3.12t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.12
[0.3.11]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.10...v0.3.11
[0.3.11t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.11
[0.3.10]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.9...v0.3.10
[0.3.10t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.10
[0.3.9]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.8...v0.3.9
[0.3.9t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.9
[0.3.8]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.7...v0.3.8
[0.3.8t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.8
[0.3.7]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.6...v0.3.7
[0.3.7t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.7
[0.3.6]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.5...v0.3.6
[0.3.6t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.6
[0.3.5]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.4...v0.3.5
[0.3.5t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.5
[0.3.4]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.3...v0.3.4
[0.3.4t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.4
[0.3.3]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.2...v0.3.3
[0.3.3t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.3
[0.3.2]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.1...v0.3.2
[0.3.2t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.2
[0.3.1]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.3.0...v0.3.1
[0.3.1t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.1
[0.3.0]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.2.1...v0.3.0
[0.3.0t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.3.0
[0.2.1]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.2.0...v0.2.1
[0.2.1t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.2.1
[0.2.0]: https://github.com/kettle-dev/kettle-gha-pins/compare/v0.1.0...v0.2.0
[0.2.0t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.2.0
[0.1.0]: https://github.com/kettle-dev/kettle-gha-pins/compare/c633526495c7db0a8721a94a71c3def0f3cc71bb...v0.1.0
[0.1.0t]: https://github.com/kettle-dev/kettle-gha-pins/releases/tag/v0.1.0
