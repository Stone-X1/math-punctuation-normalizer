# Changelog

All notable changes to Math Punctuation Normalizer are documented here.

## [1.3.2] - 2026-12-19

- Reports are created without replacing existing files.
- Abort before changing notes if the requested report cannot be created.
- If an automatic report name exists, use a numbered filename.

## [1.3.1] - 2026-12-19

- Add an English-first quickstart with a pinned source installation.
- Add a synthetic demo that verifies preview, apply and byte-for-byte restoration.
- No changes to punctuation rules, defaults or the backup format.

## [1.3.0] - 2026-12-03

### Added
- Add `--profile zh-math` for conservatively normalizing Chinese mathematical prose punctuation, including the fullwidth full stop (U+FF0E).
- Report uncertain punctuation by source file, line and column, and protect Setext headings in the new profile.
- Add `--version` and regression tests for both profiles and the preview, apply, backup and restore workflow.

### Compatibility
- Keep the historical B+ conversion as the default and expose it as `--profile bplus`.
- Preserve existing LaTeX content, CLI flags and the backup manifest format. Existing ZIP archives remain compatible with the restore tool.

## [1.2] - 2026-11-24

### Changed
- Prepare the public release and document usage and limitations.

## [1.1] - 2026-11-22

### Changed
- Preserve Markdown headings during punctuation normalization.
- Support custom backup directories.

## [1.0] - 2026-11-22

### Added
- Chinese punctuation normalization for mathematical Markdown.
- Protection for common LaTeX and Markdown structures.
- Dry-run previews and change reports.
- Backup and restore utilities.
- Automated unit tests.
