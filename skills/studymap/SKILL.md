---
name: studymap
description: "Build a visual, interactive study roadmap (phases, checklist, per-item explanation with code/practice, project, sources) for any topic. Usage: /studymap <topic or request>."
argument-hint: "<topic or request> [--out <dir>] [--lang <language>]"
---

# /studymap — visual study roadmaps for any topic

Turns a topic into a single, self-contained HTML page: a roadmap with phases, a progress checklist saved in the browser and, **for every item, an expandable explanation** (what it does, how to run/practice it with copyable blocks, what to use). The page ends with a **Sources** section.

**Agent-neutral.** These instructions work in any AI agent that can read files, search the web and write files. Treat the user's request as `$ARGUMENTS`. No interactive UI is required: the output is a file on disk.

It works for anything: programming languages, frameworks, infrastructure, human languages, math, music, finance…

## Usage

```
/studymap <topic or request in plain language> [--out <dir>] [--lang <language>]
```

| Part | Meaning |
|---|---|
| `<topic or request>` | What to learn, plus any context: current level, hours per week, deadline, background, goal. |
| `--out <dir>` | Optional. Folder to save the HTML in. Default: `./studymap/` in the current directory. |
| `--lang <language>` | Optional. Language of the page. Default: the language the request is written in (English if unclear). |

Examples:

```
/studymap Go
/studymap Rust, 8h/week, coming from Python
/studymap English B2 in 8 months, I already read well but speak little
/studymap Kubernetes for backend developers --out ~/notes/roadmaps
/studymap aprender violão do zero --lang pt-BR
```

The arguments for this run: `$ARGUMENTS`

If the arguments are empty, ask one short question ("What do you want to learn, and what is your level and time per week?") and wait.

## When to use

The user wants a roadmap, learning path, study plan or "order to study" for something, or wants to visualize and track what they will study. Do not use it for a short answer that fits in chat, or for work project schedules.

## Workflow (follow in order)

1. **Understand the request without interrogating.** Extract topic, end goal, current level, time per week, page language and useful context (e.g. "coming from Rails"). If something essential is missing, assume the most reasonable value, **state the assumptions at the top of your reply**, and continue. Ask at most one short question, and only if the topic is so ambiguous that it changes everything. If you have context about the user (stack, experience) that changes the answer, use it silently.
2. **Research before writing** (see "Research and sources"). Do not write the content from memory alone.
3. **Design the structure** (see "Roadmap structure"), from the basics to a final deliverable.
4. **Write the data** (items with explanation and practice) in the template's format.
5. **Build the page** from `template.html` (in this same folder as this file): copy it and replace only the data section.
6. **Verify** (see "Verification").
7. **Save and deliver** (see "Saving and delivery") and list the sources.

## Research and sources

Do the research yourself with web search and gather current sources. Aim for 6 to 15 sources, chosen for quality.

- **Learning order:** syllabi of well-known courses, official learning paths, community roadmaps (e.g. roadmap.sh), tables of contents of reference books, official curricula and frameworks (e.g. CEFR for human languages, exams such as IELTS/JLPT/DELF/DELE, vendor certification outlines, school curricula).
- **Technical content:** official documentation first; then the project's official blog; then well-known books and courses.
- **Currency:** confirm versions, new features and deprecations. Never state versions from memory.
- **Cross-check** the order of the phases against at least 2 sources. If they disagree, pick the most didactic order and say so in one line in the Sources section.
- **Record** for each source: title, URL, and **what you used from it** (e.g. "topic order for phase 2"). Only use URLs you actually opened or that appeared in search results. Never invent links.
- **Copyright:** do not copy passages from courses, books or sites. Rewrite in your own words; quote at most a few words. Do not reproduce song lyrics, poems or book chapters.
- Be honest about what comes from your own knowledge (code samples, model phrases, exercises) and that it was not executed or reviewed by a domain expert.

## Roadmap structure

- **4 to 7 phases**, from the basics to a final deliverable. Each phase has: an icon (emoji), a color, a title, an estimated duration, a one-sentence goal, **groups** of items, a **phase deliverable** (something concrete the learner produces) and 2–4 resources with links.
- **6 to 20 items per phase**, grouped by theme (e.g. "Basics", "Data", "Errors"). Each item is a verifiable skill or command, not a vague topic.
- **Realistic durations** for the user's weekly time; show the total on the page.
- **A hands-on project or practice in steps (M1…Mn)**, each linked to the phase that unlocks it. For non-technical topics use "applied practice" (weekly conversations, a presentation, a composition, a mock exam…).
- **A visual goal map** (optional, but good): a simple SVG diagram of what the learner will build or master (architecture, concept map, level pyramid). Use the template's `.box .api .in .ln .ws .sm` classes.
- **A "Coming from X" table** (optional): if the learner already knows a related technology or language, show equivalents (e.g. Sidekiq → asynq; "he/she" → "kare/kanojo").
- **A recommended material order** (optional): 4–7 resources in sequence.

### What goes in each item (the 3 fields)

| Field | Heading on the page | What to write |
|---|---|---|
| `w` | 📖 What it does | 2–4 clear sentences: what it is, what it is for, the main pitfall. |
| `c` | ▶️ How to run it | One or more **blocks**: `[label, text]`. Terminal commands, code, example phrases with translation, a worked exercise, a formula plus example, a training routine. The label says the kind ("terminal", "Go", "SQL", "YAML", "Phrases", "Exercise"). |
| `u` | 🧰 What to use | Tools, libraries, apps, alternatives, when to pick each, and what to avoid. |

Adapt "How to run it" to the domain:

- **Programming / technology:** install → command → minimal code that runs → how to test it. Short, correct, idiomatic code; brief comments explaining the why.
- **Human languages:** grammar pattern + 3–5 model sentences with translation + a production exercise (speak/write) + a tool (Anki, shadowing, tutoring, immersion). Level goal (e.g. CEFR).
- **Science / math:** definition, formula, step-by-step worked example, an exercise with a short answer key.
- **Music / art / sport:** exercise, duration, tempo/load, a progress metric.
- **Business / career:** framework, template, checklist and a filled-in example.

People find walls of text hard to read: prefer lists, blocks and short tables inside an item; avoid long paragraphs.

## Page template

The page template is the file **`template.html`, next to this `SKILL.md`**. Read it, copy it to the output path, and **replace only the section between `@@DATA-START@@` and `@@DATA-END@@`** (keep the markers). Do not change the rest without a reason: the template is tested. Do not rewrite the page from scratch.

Conventions for the text in the data (apply to `t`, `w`, `u`, `goal`, `milestone`, etc.):

- `[[text]]` becomes inline code.
- In code blocks use `§` in place of a backtick; the renderer converts it back.
- Code/practice blocks are template literals: use **real line breaks** between lines. **Never** write `${`, a backtick or a raw backslash. Only when the displayed text must contain the two characters `\n` (e.g. a Go `Printf("...\n")`) write `\\n`; for a shell line continuation shown as `\`, write `\\`.
- **Checkbox IDs** come from position (`phase-group-item`). When revising a published roadmap, **do not reorder or remove existing items** (only append) so that saved progress is preserved. Each roadmap needs a unique `storageKey`.
- Phase colors with AA contrast for white text: `#475569 #0e7490 #6d28d9 #047857 #b45309 #be123c #1d4ed8 #a21caf`.
- **Another language:** set `META.lang` and override the interface strings through `UI` (see `DEFAULT_UI` in the template for every key). Write all data text in that language.

## Verification (mandatory before delivering)

1. **Script syntax:** extract the code between `<script>` and `</script>` and run `new Function(js)` in Node.
2. **Rendering:** with `jsdom` (`npm i jsdom` in a temp folder, run Node from there), load the HTML with `runScripts: 'dangerously'` and check: `.item` count and `details.exp` count match what you planned, `input[data-id]` has no duplicates, no `§` or `[[`/`]]` in the visible text (remove `<script>` first), and the counter pill reads "0 of N items" with the right N.
3. **Content:** re-read 3–5 random items: does the code or command do what the text says? Do versions and names match the sources? Were the links in Sources actually opened or taken from search results?
4. Fix and repeat. Only then deliver.

## Saving and delivery

1. **Always save the page to a folder.** Default `./studymap/` in the current working directory (or the `--out` directory). Create it if needed (`mkdir -p`). File name: `<topic-slug>.html`, where the slug is lowercase ASCII with hyphens (`rust`, `english-b2`, `kubernetes-for-backend`). If the file already exists and the user is not asking for a revision, add a numeric suffix (`rust-2.html`) instead of overwriting. When revising, overwrite the same file and keep existing item order.
2. **Only report the location. Do not open the browser** and do not publish the page anywhere (no artifact, no upload): the saved file is the deliverable. Give the full path and the command to open it, matching the user's system:
   - **WSL** (`/proc/version` contains `microsoft`): a Linux path does not work with `explorer.exe`. Convert it first with `wslpath -w`:
     - Windows path (to paste in the Explorer address bar or the browser): `wslpath -w <file>`
     - Open command: `explorer.exe "$(wslpath -w <file>)"` (or `wslview <file>` if installed)
   - **macOS:** `open <file>`
   - **Linux:** `xdg-open <file>`
   - **Windows:** `start <file>`
3. Show only the command for the user's system, not the whole list.
4. **Keep the final reply short:** what the page contains (phases, number of items, project), the **assumptions** you made (level, time per week, language), the saved path and the open command, a note that progress is stored only in that browser, and a **"Sources:"** list with `[Title](URL)` for every source used, plus the reminder that examples and exercises were written by you and deserve a check. Do not repeat the phase contents in chat.
5. Offer one real next step in a line (e.g. adjust the duration, go deeper into a phase, generate a complementary roadmap).

## Quality checklist

- Every item is a verifiable skill and has `w`, `c` (when there is something to run or practice) and `u`.
- Every phase ends in a concrete deliverable; the final project or practice ties the phases together.
- The order is justifiable by at least two sources; versions and facts were checked as current.
- Short text, blocks and lists instead of paragraphs; no jargon left unexplained on first use.
- Sources section present, with what was used from each and the honesty note.
- No copied passages from protected material.
- The HTML was saved to the output folder and its path was reported.