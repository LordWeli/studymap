# Changelog

All notable changes to this project are documented here. Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Screenshot of the top of a generated roadmap (`assets/preview.png`) in both READMEs.

### Changed
- Delivery now only reports the saved path and the open command for the user's system; the skill no longer opens the browser or publishes the page as an artifact.
- WSL: the open command converts the path with `wslpath -w` before calling `explorer.exe`.

## [1.0.0] - 2026-11-26

### Added
- `/studymap <topic> [--out <dir>] [--lang <language>]` skill that builds a visual, interactive study roadmap as a single HTML file.
- Saves the result to `./studymap/<topic-slug>.html` (or `--out`).
- Per-item explanation (what, how, what to use) with copyable code/practice blocks, hands-on project steps and a Sources section.
- Progress checklist saved in the browser (`localStorage`).
- Interface strings overridable through `UI`, for roadmaps in any language.
- `scripts/install.sh`, English and Portuguese (pt-BR) READMEs and `AGENTS.md`.
