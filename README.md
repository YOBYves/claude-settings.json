# claude-settings.json

Configuration Claude Code partagée : plugins **ECC** (`ecc@ecc`) et **Replica** (`replica-skill@replica-skill`), plus les skills **find-skills** (`.claude/skills/find-skills`) et **free-llm-apis** (`.claude/skills/free-llm-apis`, liste des API LLM gratuites, issu de [nejib1/Free-LLM](https://github.com/nejib1/Free-LLM) sous licence MIT, version auditée `fa78289`).

## Utilisation

- **Dans un projet** : copiez `.claude/settings.json` dans le dossier `.claude/` du projet.
  Claude Code proposera d'installer les deux plugins à l'ouverture du projet.
- **Pour tout votre compte (votre machine)** : fusionnez le contenu de `.claude/settings.json`
  dans `~/.claude/settings.json`.
- **Environnement cloud Claude Code** : `setup-script.sh` est la **source unique**. Le champ
  *Setup script* de l'environnement ne contient qu'un lanceur qui télécharge ce fichier
  depuis `main` et l'exécute : il suffit de modifier et pousser ce fichier, sans toucher
  à l'environnement. Il installe à chaque nouvelle session : Spec Kit, Superpowers,
  Replica, wshobson/agents, les plugins officiels anthropics/skills, REA, ECC (avec hooks
  et règles communes), et les skills find-skills, karpathy-guidelines et free-llm-apis.

  Lanceur à mettre dans le champ *Setup script* :

  ```bash
  #!/bin/bash
  # Exécute setup-script.sh du dépôt YOBYves/claude-settings.json (source unique)
  U=https://raw.githubusercontent.com/YOBYves/claude-settings.json/main/setup-script.sh
  S=$(mktemp)
  if ! curl -fsSL "$U" -o "$S"; then
    S=claude-settings.json/setup-script.sh  # secours : copie clonée dans la session
  fi
  [ -f "$S" ] && bash "$S" || true
  ```
