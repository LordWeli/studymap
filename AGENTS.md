# AGENTS.md

Instructions for any AI agent (Claude Code, Codex, Gemini CLI, Cursor, Copilot, ...) using or editing this repo.

## To USE the skill (generate a roadmap)

1. Read `skills/studymap/SKILL.md` and follow it. The user's request is the arguments: `<topic or request> [--out <dir>] [--lang <language>]`.
2. Use `skills/studymap/template.html` as the page base: copy it and replace only the data block.
3. Save to `./studymap/<topic-slug>.html` (or `--out`), then report the path and the sources.

Those two files are all the skill needs. No slash command or interactive UI is required.

## To CHANGE this repo

- Edit the instructions in `skills/studymap/SKILL.md` and the page in `skills/studymap/template.html`. There is no build step.
- Test with a real run (generate a roadmap and open it). Update `CHANGELOG.md`.
- Keep all content in English (`README.pt-BR.md` is the only translation).
- Never reorder or remove item IDs of published roadmaps: saved progress depends on them.
- Roadmap data must come from researched sources; list them and be honest about what was not verified.
