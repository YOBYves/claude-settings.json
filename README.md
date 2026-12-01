# claude-settings.json

Configuration Claude Code partagée : plugins **ECC** (`ecc@ecc`) et **Replica** (`replica-skill@replica-skill`), plus les skills **find-skills** (`.claude/skills/find-skills`) et **free-llm-apis** (`.claude/skills/free-llm-apis`, liste des API LLM gratuites, issu de [nejib1/Free-LLM](https://github.com/nejib1/Free-LLM) sous licence MIT, version auditée `fa78289`).

## Utilisation

- **Dans un projet** : copiez `.claude/settings.json` dans le dossier `.claude/` du projet.
  Claude Code proposera d'installer les deux plugins à l'ouverture du projet.
- **Pour tout votre compte (votre machine)** : fusionnez le contenu de `.claude/settings.json`
  dans `~/.claude/settings.json`.
- **Environnement cloud Claude Code** : `setup-script.sh` est la copie de référence du
  champ *Setup script* de l'environnement cloud (à garder synchronisés). Il installe à
  chaque nouvelle session : Spec Kit, Superpowers, Replica, wshobson/agents, les plugins
  officiels anthropics/skills, REA, ECC (avec hooks), et les skills find-skills,
  karpathy-guidelines et free-llm-apis.
