## [10.0.0] - 2026-12-11

### Changed

- On Rails versions that have their own `Relation#distinct_on` (Rails main,
  after 8.1), arel-extensions no longer replaces it: `distinct_on` and
  `distinct_on!` are Rails' own. Rails' version adds to earlier
  `distinct_on` calls instead of replacing them, raises without arguments,
  and works on databases other than PostgreSQL. Rails 8.0 and 8.1 keep
  arel-extensions' implementation.

### Removed

- **Breaking:** the `uniq_on` / `uniq_on!` aliases of `distinct_on` /
  `distinct_on!`, on every Rails version. They dated from Rails' old `uniq`
  alias for `distinct`. Call `distinct_on` instead.

### Fixed

- `distinct_on` no longer calls `Relation#klass`, which Rails' Active Record
  test suite removes; it uses `Relation#model`.

## [9.1.0] - 2026-09-10

### Added

- PostgreSQL's positional range operators on attributes: `strictly_left_of`
  (`<<`), `strictly_right_of` (`>>`), `not_extend_right_of` (`&<`),
  `not_extend_left_of` (`&>`) and `adjacent_to` (`-|-`).

### Changed

- The Sunstone visitor handles `Arel::Nodes::Not` in place of the
  `Arel::Nodes::NotOverlaps` it used to name, which never existed — so
  `attribute.overlaps(x).not` now serializes where nothing could before.

### Fixed

- `contained_by` now accepts a Ruby Range, so range columns work with all three
  range predicates.

## [9.0.1] - 2026-08-30

### Security
- Fixed a SQL injection in the PostgreSQL visitor's JSON path handling
  ([GHSA-75hc-9q9v-9cv2], CWE-89, high). `key`/`dig` path segments were
  interpolated straight into a `#>'{...}'` array literal, so a segment
  containing `}'` could close the literal and have the rest of it executed as
  SQL. Most reachable through activerecord-filter, where a filter key like
  `"metadata.<payload>"` on a json/jsonb column puts request input into `dig`.
  Segments are now emitted as a quoted `#> array[...]`, which PostgreSQL folds
  back to the same `text[]` constant (existing expression indexes still match).
  Reported by [@saidM](https://github.com/saidM).
- `cast_as` now validates the type name and raises `ArgumentError` unless it
  looks like a type identifier. Not reachable from activerecord-filter, but it
  was the same class of raw interpolation.

### Changed
- A path segment is now always a single segment: `key('a,b')` emits
  `array['a,b']`, where the old raw `'{a,b}'` literal let PostgreSQL split it
  on the comma into two segments. Use `dig('a', 'b')` for multi-segment paths.

[GHSA-75hc-9q9v-9cv2]: https://github.com/malomalo/arel-extensions/security/advisories/GHSA-75hc-9q9v-9cv2

## [9.0.0] - 2026-08-27

### Changed
- Switched to independent Semantic Versioning. Prior releases tracked the Rails
  major/minor line; the version number no longer maps to a Rails version.
- Require Ruby >= 3.3.
- Require ActiveRecord >= 8.0, < 9.0 (dropped support for Rails older than 8.0).

### Added
- `gem.description` and gemspec `metadata` (source, changelog, MFA-required).

### Packaging
- Slimmed the published gem to `lib`, `ext`, `LICENSE`, and `README.md`; removed
  the deprecated `test_files` declaration.

### Documentation
- Documented the features arel-extensions adds (DISTINCT ON, NULLS ordering,
  array/JSON predicates, full-text search, GIS, binary values) in the README.
- Documented that the GIS predicates (`#intersects`, `#within`) require the
  optional `rgeo` gem unless passed an Arel node.

## Earlier releases

Prior versions tracked the matching Rails release. See the Git tags for details:

- [8.1.0] - 2025-12-22
- [8.0.0] - 2025-01-27
- [7.0.1] - 2023-05-31
- [7.0.0] - 2022-12-07
- [6.1.0] - 2021-01-14
- [6.0.0.7] - 2019-11-04
- [6.0.0.2] - 2019-08-12

[10.0.0]: https://github.com/malomalo/arel-extensions/releases/tag/v10.0.0
[9.1.0]: https://github.com/malomalo/arel-extensions/releases/tag/v9.1.0
[9.0.1]: https://github.com/malomalo/arel-extensions/releases/tag/v9.0.1
[9.0.0]: https://github.com/malomalo/arel-extensions/releases/tag/v9.0.0
[8.1.0]: https://github.com/malomalo/arel-extensions/releases/tag/v8.1.0
[8.0.0]: https://github.com/malomalo/arel-extensions/releases/tag/v8.0.0
[7.0.1]: https://github.com/malomalo/arel-extensions/releases/tag/v7.0.1
[7.0.0]: https://github.com/malomalo/arel-extensions/releases/tag/v7.0.0
[6.1.0]: https://github.com/malomalo/arel-extensions/releases/tag/v6.1.0
[6.0.0.7]: https://github.com/malomalo/arel-extensions/releases/tag/v6.0.0.7
[6.0.0.2]: https://github.com/malomalo/arel-extensions/releases/tag/v6.0.0.2
