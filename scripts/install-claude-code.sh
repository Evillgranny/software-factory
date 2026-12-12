#!/usr/bin/env bash
# Copies the software factory into a project for Claude Code:
#   agents/       -> <project>/.claude/agents/
#   skills/       -> <project>/.claude/skills/
#   permissions/  -> <project>/docs/permissions/
#   AGENTS.md, docs/agents/ and .claude/settings.json from the templates.
# The example spec and code (docs/specs/, examples/) stay in the kit.
# Never overwrites a file or a link that already exists; prints what it copied and what it skipped.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <project-path>" >&2
  exit 2
fi

kit="$(cd "$(dirname "$0")/.." && pwd)"
project="$(cd "$1" && pwd)"

copied=0
skipped=0

# Copies one file unless the target exists, a dangling link included.
copy_file() {
  local from="$1" to="$2"
  if [[ -e "$to" || -L "$to" ]]; then
    echo "skip  ${to#"$project"/} (exists)"
    skipped=$((skipped + 1))
    return
  fi
  mkdir -p "$(dirname "$to")"
  cp "$from" "$to"
  echo "copy  ${to#"$project"/}"
  copied=$((copied + 1))
}

# Copies every file under a kit folder into a project folder, keeping the layout.
copy_tree() {
  local from_dir="$1" to_dir="$2" file
  while IFS= read -r -d '' file; do
    copy_file "$file" "$to_dir/${file#"$from_dir"/}"
  done < <(find "$from_dir" -type f -print0)
}

copy_tree "$kit/agents" "$project/.claude/agents"
copy_tree "$kit/skills" "$project/.claude/skills"
copy_tree "$kit/docs/agents" "$project/docs/agents"
copy_tree "$kit/permissions" "$project/docs/permissions"
copy_file "$kit/AGENTS.md" "$project/AGENTS.md"
copy_file "$kit/.claude/settings.example.json" "$project/.claude/settings.json"

if [[ ! -e "$project/CLAUDE.md" && ! -L "$project/CLAUDE.md" ]]; then
  ln -s AGENTS.md "$project/CLAUDE.md"
  echo "link  CLAUDE.md -> AGENTS.md"
fi

echo
echo "$copied copied, $skipped skipped."
echo "Next: edit AGENTS.md and docs/agents/ for this repository, narrow .claude/settings.json,"
echo "apply docs/permissions/ in your services, then start: claude --agent orchestrator"
