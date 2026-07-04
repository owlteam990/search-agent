#!/usr/bin/env bash
# 将 skills/ 链接到 Cursor 或 Claude Code 的 skills 目录

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_SRC="${ROOT}/skills"

usage() {
  echo "Usage: $0 [cursor|claude|all]"
  echo "  cursor  -> ${ROOT}/.cursor/skills/"
  echo "  claude  -> ${ROOT}/.claude/skills/"
  echo "  all     -> both"
  exit 1
}

link_skills() {
  local target_dir="$1"
  mkdir -p "${target_dir}"

  for skill_dir in "${SKILLS_SRC}"/*/; do
    local name
    name="$(basename "${skill_dir}")"
    local link_path="${target_dir}/${name}"

    if [[ -L "${link_path}" ]]; then
      rm "${link_path}"
    elif [[ -d "${link_path}" ]]; then
      echo "skip ${link_path} (directory exists, not a symlink)"
      continue
    fi

    ln -s "${skill_dir%/}" "${link_path}"
    echo "linked ${name} -> ${link_path}"
  done
}

[[ $# -eq 1 ]] || usage

case "$1" in
  cursor)
    link_skills "${ROOT}/.cursor/skills"
    ;;
  claude)
    link_skills "${ROOT}/.claude/skills"
    ;;
  all)
    link_skills "${ROOT}/.cursor/skills"
    link_skills "${ROOT}/.claude/skills"
    ;;
  *)
    usage
    ;;
esac

echo "Done."
