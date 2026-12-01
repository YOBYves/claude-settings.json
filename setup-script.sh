#!/bin/bash
# SOURCE UNIQUE du Setup script de l'environnement cloud Claude Code.
# L'environnement ne contient qu'un petit lanceur qui télécharge et exécute ce fichier
# depuis la branche main : toute modification poussée ici s'applique aux nouvelles sessions.

# Install GitHub Spec Kit (specify CLI)
export PATH="$HOME/.local/bin:/opt/node22/bin:$PATH"
command -v uv >/dev/null || pip install -q uv
uv tool install --force specify-cli --from git+https://github.com/github/spec-kit.git || true

# Install Superpowers plugin for Claude Code
claude plugin marketplace add anthropics/claude-plugins-official || true
claude plugin marketplace update claude-plugins-official || true
claude plugin install superpowers@claude-plugins-official || true

# Install Replica skills (github.com/Jakeschincariol/replica-skill)
rm -rf /tmp/replica-skill
(git clone -q --depth 1 https://github.com/Jakeschincariol/replica-skill /tmp/replica-skill && mkdir -p ~/.claude/skills && cp -r /tmp/replica-skill/replica-* ~/.claude/skills/) || true

# Skills find-skills (vercel-labs/skills) et karpathy-guidelines (multica-ai)
for s in "vercel-labs/skills/main/skills/find-skills" "multica-ai/andrej-karpathy-skills/main/skills/karpathy-guidelines"; do
  n=$(basename "$s"); mkdir -p ~/.claude/skills/$n
  curl -fsSL "https://raw.githubusercontent.com/$s/SKILL.md" -o ~/.claude/skills/$n/SKILL.md || true
done

# wshobson/agents : tous les plugins locaux sauf les 2 a hooks
claude plugin marketplace add wshobson/agents || true
M=~/.claude/plugins/marketplaces/claude-code-workflows/.claude-plugin/marketplace.json
PY='import json,sys
for p in json.load(open(sys.argv[1]))["plugins"]:
    if isinstance(p.get("source"), str) and p["name"] not in ("protect-mcp", "review-agent-governance"):
        print(p["name"])'
for p in $(python3 -I -c "$PY" "$M" 2>/dev/null); do
  claude plugin install "$p@claude-code-workflows" >/dev/null 2>&1 || true
done

# anthropics/skills : les 5 plugins officiels
claude plugin marketplace add anthropics/skills || true
for p in document-skills example-skills claude-api academy-guide discernment-nudge; do
  claude plugin install "$p@anthropic-agent-skills" || true
done

# REA (morluto/rea) : retro-ingenierie
claude plugin marketplace add morluto/rea || true
claude plugin install rea@rea || true

# ECC (affaan-m/ecc) avec ses hooks, profil standard, et ses dependances npm
claude plugin marketplace add affaan-m/ecc || true
claude plugin install ecc@ecc --config hooks_enabled=true --config hook_profile=standard || true
for d in ~/.claude/plugins/cache/ecc/ecc/*/; do
  (cd "$d" && npm ci --omit=dev --ignore-scripts --no-audit --no-fund) || true
done

# Règles communes ECC
rm -rf /tmp/ecc-src && git clone -q --depth 1 https://github.com/affaan-m/ECC /tmp/ecc-src \
  && mkdir -p ~/.claude/rules/ecc && cp -R /tmp/ecc-src/rules/common ~/.claude/rules/ecc/ || true

# Skill free-llm-apis (nejib1/Free-LLM, MIT) - fige sur le commit audite fa78289
FL=https://raw.githubusercontent.com/nejib1/Free-LLM/fa7828953ba6a4f048a618d803ed362f8d49a0e0
mkdir -p ~/.claude/skills/free-llm-apis && \
  curl -fsSL "$FL/skills/free-llm-apis/SKILL.md" -o ~/.claude/skills/free-llm-apis/SKILL.md || true
