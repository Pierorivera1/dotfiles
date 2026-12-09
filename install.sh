#!/usr/bin/env bash
# Link personal skills, global agent instructions and Claude Code settings from
# this repository, and seed the Codex config on machines that do not have one
# yet. Safe to rerun.
set -euo pipefail

REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"
AGENTS_SKILLS="$HOME/.agents/skills"
STAMP="$(date +%Y%m%d-%H%M%S)"
failed=0

points_into_repo() {
    [[ -L "$1" ]] && [[ "$(readlink -- "$1")" == "$REPO"/* ]]
}

# Link $1 to $2. Replaces stale links into this repo. An existing file with the
# same content is replaced; a different one is backed up first.
link() {
    local source="$1" destination="$2"

    if [[ -L "$destination" && "$(readlink -f -- "$destination")" == "$source" ]]; then
        printf 'Already linked: %s\n' "$destination"
        return
    fi
    if points_into_repo "$destination"; then
        rm -- "$destination"
    elif [[ -f "$destination" && ! -L "$destination" ]]; then
        if cmp -s -- "$source" "$destination"; then
            rm -- "$destination"
        else
            mv -- "$destination" "$destination.bak-$STAMP"
            printf 'Backed up: %s.bak-%s\n' "$destination" "$STAMP"
        fi
    elif [[ -e "$destination" || -L "$destination" ]]; then
        printf 'Skipped existing path: %s\n' "$destination" >&2
        failed=1
        return
    fi
    mkdir -p -- "$(dirname -- "$destination")"
    ln -s -- "$source" "$destination"
    printf 'Linked: %s\n' "$destination"
}

# Remove links into this repository that no longer resolve, such as skills
# that were deleted or moved.
prune_dangling() {
    local dir="$1" entry
    [[ -d "$dir" ]] || return 0
    for entry in "$dir"/*; do
        if points_into_repo "$entry" && [[ ! -e "$entry" ]]; then
            rm -- "$entry"
            printf 'Removed stale link: %s\n' "$entry"
        fi
    done
}

# --- Personal skills: Codex reads ~/.agents/skills, Claude Code ~/.claude/skills.
prune_dangling "$AGENTS_SKILLS"
prune_dangling "$CLAUDE_DIR/skills"
prune_dangling "$CODEX_DIR/skills"
for source in "$REPO"/skills/*; do
    [[ -f "$source/SKILL.md" ]] || continue
    name="${source##*/}"
    # Codex also reads ~/.codex/skills; a second link there lists the skill twice.
    if points_into_repo "$CODEX_DIR/skills/$name"; then
        rm -- "$CODEX_DIR/skills/$name"
        printf 'Removed duplicate link: %s\n' "$CODEX_DIR/skills/$name"
    fi
    link "$source" "$AGENTS_SKILLS/$name"
    link "$source" "$CLAUDE_DIR/skills/$name"
done

# --- Global agent instructions, one file for every agent. ~/.agents/AGENTS.md
# first, so an existing CLAUDE.md link to it counts as already linked.
link "$REPO/agents/AGENTS.md" "$HOME/.agents/AGENTS.md"
link "$REPO/agents/AGENTS.md" "$CLAUDE_DIR/CLAUDE.md"
link "$REPO/agents/AGENTS.md" "$CODEX_DIR/AGENTS.md"

# --- Claude Code settings, key bindings and status line.
for file in settings.json keybindings.json statusline.sh; do
    link "$REPO/claude/$file" "$CLAUDE_DIR/$file"
done

# --- Codex: copy the config only when none exists, since Codex writes
# machine-specific entries (project trust, plugins, MCP servers) into it.
mkdir -p -- "$CODEX_DIR"
if [[ ! -e "$CODEX_DIR/config.toml" ]]; then
    cp -- "$REPO/codex/config.toml" "$CODEX_DIR/config.toml"
    printf 'Created: %s\n' "$CODEX_DIR/config.toml"
else
    printf 'Kept existing config: %s (merge codex/config.toml by hand)\n' "$CODEX_DIR/config.toml"
fi

if (( failed )); then
    printf 'Some paths already exist and were skipped. Review them and rerun.\n' >&2
    exit 1
fi
printf 'Done. Third-party skills are listed in %s/SKILLS.md.\n' "$REPO"
