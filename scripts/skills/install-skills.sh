#!/usr/bin/env bash

set -euo pipefail

if ! command -v npx >/dev/null 2>&1; then
    echo "npx is required. Install Node.js first (recommend nvm)." >&2
    exit 1
fi

SKILLS_DIR="${HOME}/.agents/skills"

# 格式：<source>|<安裝後的資料夾名>
# source 給 npx skills add；資料夾名用來判斷是否已裝
SKILLS=(
    "vercel-labs/skills@find-skills|find-skills"
    "anthropics/skills@skill-creator|skill-creator"
    "anthropics/skills@frontend-design|frontend-design"
    "anthropics/skills@mcp-builder|mcp-builder"
    "anthropics/skills@webapp-testing|webapp-testing"
    "anthropics/claude-code@Skill Development|skill-development"
    "anthropics/claude-code@Agent Development|agent-development"
    "anthropics/claude-code@Command Development|command-development"
    "anthropics/claude-code@Hook Development|hook-development"
    "anthropics/claude-code@MCP Integration|mcp-integration"
    "vercel-labs/agent-skills@vercel-react-best-practices|vercel-react-best-practices"
    "vercel-labs/agent-skills@web-design-guidelines|web-design-guidelines"
    "vercel-labs/agent-browser@agent-browser|agent-browser"
    "xixu-me/skills@use-my-browser|use-my-browser"
    "github/awesome-copilot@documentation-writer|documentation-writer"
    "github/awesome-copilot@git-commit|git-commit"
    "github/awesome-copilot@gh-cli|gh-cli"
    "obra/superpowers@requesting-code-review|requesting-code-review"
    "wshobson/agents@unity-ecs-patterns|unity-ecs-patterns"
    "zpqq132555/skills@cocos-creator-3x-cn|cocos-creator-3x-cn"
)

installed=0
skipped=0
failed=0

for entry in "${SKILLS[@]}"; do
    src="${entry%|*}"
    dir="${entry##*|}"
    target="${SKILLS_DIR}/${dir}"

    if [ -d "${target}" ]; then
        echo "✓ skip (already installed): ${dir}"
        skipped=$((skipped + 1))
        continue
    fi

    echo "→ installing: ${src}"
    if npx -y skills add "${src}" -g -y >/dev/null 2>&1; then
        echo "  ✓ done: ${dir}"
        installed=$((installed + 1))
    else
        echo "  ✗ failed: ${src}" >&2
        failed=$((failed + 1))
    fi
done

echo
echo "Summary: installed=${installed}  skipped=${skipped}  failed=${failed}"
echo "Location: ${SKILLS_DIR} (Claude Code 自動讀 symlink 於 ~/.claude/skills/)"
