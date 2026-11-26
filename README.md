<div align="center">
  <a href="https://claude.com/claude-code">
    <img src="https://img.shields.io/badge/Claude%20Code-Skill-d97757?logo=anthropic&logoColor=white" alt="Claude Code Skill">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License: MIT">
  </a>
  <a href="docs/index.html">
    <img src="https://img.shields.io/badge/Study-Roadmap-0e7490" alt="Study Roadmap">
  </a>
</div>

</br>

<div align="center">
  🇧🇷 <a href="README.pt-BR.md">Leia em português</a>
</div>

</br>

A skill for AI agents that builds a **visual, interactive study roadmap** for any topic: a programming language, a technology, a spoken language, an instrument, an exam, anything you want to learn.

```
/studymap <topic or request> [--out <dir>] [--lang <language>]
```

![How /studymap works](assets/flow.svg)

Each roadmap is a **single self-contained HTML file** with:

- phases with a recommended order, estimated weeks and a milestone;
- a checklist with **progress saved in your browser** (per-phase and overall rings);
- for every item an **explanation**: what it is, how to do it (commands / code / phrases / exercises) and what you can use;
- a hands-on project broken into steps;
- a **Sources** section listing what the content was based on.

</br>

![Top of a generated roadmap: overall progress ring, duration and the phase overview](assets/preview.png)

<sub>Top of a roadmap generated with <code>/studymap English B2 in 8 months, 30 min a day</code>, with some items already checked.</sub>

## Install

```bash
git clone https://github.com/lordweli/studymap && cd studymap
scripts/install.sh
```

The script copies `skills/studymap` to `~/.claude/skills`. For another agent, pass its skills folder: `scripts/install.sh <target-dir>`.

## Usage

```
/studymap Go
/studymap Rust, 8h/week, coming from Python
/studymap English B2 in 8 months, 30 min a day
/studymap Kubernetes for backend developers --out ~/notes/roadmaps
/studymap aprender violão do zero --lang pt-BR
```

| Argument | Meaning |
|---|---|
| `<topic or request>` | Plain language: topic, goal, level, time available, background. |
| `--out <dir>` | Output folder. Default: `./studymap/` in the current directory. |
| `--lang <language>` | Language of the roadmap. Default: the language you wrote the request in. |

The HTML is saved to `./studymap/<topic-slug>.html` (never overwriting an existing file unless you are revising it). The agent prints the full path and how to open it.

## How it works

1. The agent researches the topic (official docs, well-regarded courses, curricula) and records the sources.
2. It writes the roadmap data (phases, items, project, sources).
3. It copies `template.html` and replaces only its data block, then verifies and saves the file.

Progress lives in your browser's `localStorage`, so it is per browser/device.

## Repository layout

```
skills/studymap/SKILL.md       the instructions
skills/studymap/template.html  the page template (the only other file the skill uses)
scripts/install.sh             copies the skill to an agent's skills folder
assets/flow.svg                diagram used in the READMEs
assets/preview.png             screenshot of a generated roadmap used in the READMEs
AGENTS.md                      instructions for any AI agent
```

## Contributing

1. Open an **issue** describing the change before you start.
2. Once it is agreed, **fork** the repository.
3. Make your changes:
   - `skills/studymap/SKILL.md` for the instructions;
   - `skills/studymap/template.html` for the page.
4. **Test** with a real `/studymap` run.
5. Update `CHANGELOG.md`.
6. Open a **pull request** that references the issue (`Closes #123`).
7. If the change has a visual effect, attach **images or a video** to the PR showing before and after.

## License

[MIT](LICENSE)
