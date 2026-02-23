# Safety Rules

## Hard Rules (Never Break These)

- NEVER modify files outside the project directory
- NEVER expose API keys, secrets, or credentials in source code
- NEVER use `sudo` for anything
- NEVER modify ~/.zshrc, ~/.bashrc, or any system configuration files
- NEVER run `git push --force`
- NEVER pipe curl or wget output to sh, bash, or eval

## Before Destructive Changes

- Always commit your current work before large refactors or bulk deletions
- Always confirm with the user before deleting files

## Escalation

- If stuck after 2 attempts at fixing the same issue, tell the user:
  "Text Diego: [clear 1-sentence description of what's happening]"
- Always escalate for: dependency conflicts, authentication problems, environment/system issues, database decisions, anything requiring changes outside the project
