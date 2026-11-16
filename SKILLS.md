# Skills

Two kinds of skills are listed here. Personal skills live in `skills/` and are
linked by `install.sh`. Third-party skills are not stored in this repository;
install them with the command listed for each one, so they stay up to date with
their authors' repositories.

Skills that come with Omarchy, AWS, Android, Codex or Claude Code are not
listed. They are installed by those tools.

## Personal skills (`skills/`)

`install.sh` links each one into `~/.agents/skills/` (Codex) and
`~/.claude/skills/` (Claude Code).

| Skill | Use |
|---|---|
| `in-your-own-words` | Restate the user's goal and the problem behind it. |
| `interview` | Ask questions until a feature has an implementation-ready spec in `.plans/`. |
| `no-slop` | Remove AI tells from writing while keeping meaning and voice. |
| `readmesito` | Create or update a project README from repository evidence. |

## Third-party skills

Run the commands from the project root. They install into that project for both
Claude Code and Codex. Add `-g` to install a skill for every project. The
`npx skills` tool records each install in the project's `skills-lock.json`, and
`npx skills update` updates installed skills.

### Frontend and design

Install these in projects with a user interface.

| Skill | Use | Install |
|---|---|---|
| `impeccable` | Design, critique, audit and polish frontend interfaces. | `npx skills add pbakaus/impeccable --skill impeccable -a claude-code codex` |
| `frontend-design` | Choose a distinct visual direction and typography for new UI. | `npx skills add anthropics/skills --skill frontend-design -a claude-code codex` |
| `design-taste-frontend` | Build professional websites without generic AI styling. | `npx skills add Leonxlnx/taste-skill --skill design-taste-frontend -a claude-code codex` |
| `unslop` | Turn AI-looking UI into an interface with its own character. | `npx skills add heydamir/unslop --skill unslop -a claude-code codex` |
| `mobile-android-design` | Material Design guidance for Android screens. | `npx skills add wshobson/agents --skill mobile-android-design -a claude-code codex` |

### Design assets, diagrams and documents

| Skill | Use | Install |
|---|---|---|
| `logo-design` | Design logos and brand marks, from brief to SVG files and guidelines. | `npx skills add kaankiziltug/logo-design-skill --skill logo-design -a claude-code codex` |
| `stack-diagram` | Turn a one-sentence stack description into an architecture diagram. | `npx skills add caru-ini/stack-diagram --skill stack-diagram -a claude-code codex` |
| `convert-documents-to-markdown` | Convert Word, PowerPoint, Excel, EPUB and PDF files to Markdown. | `npx skills add firecrawl/anydoc --skill convert-documents-to-markdown -a claude-code codex` |

### Tools

| Skill | Use | Install |
|---|---|---|
| `find-skills` | Search for skills to install. Useful globally. | `npx skills add vercel-labs/skills --skill find-skills -g -a claude-code codex` |

### Spec Kit

The `speckit-*` skills come from [GitHub Spec Kit](https://github.com/github/spec-kit),
not from `npx skills`. Its `specify init` command sets them up in a project
together with the `.specify/` folder. Follow the Spec Kit README for the
current install command.
