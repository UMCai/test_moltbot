Agent usage policy

Overview

This file codifies minimal rules for the coding agent (Claw) when operating on behalf of the user in this workspace.

Principal rules

- Venv usage: The agent MUST use the project venv at ~/.venvs/molt by default (or .venv in-repo if present). See MEMORY.md for the canonical venv path.

- Push/remote operations: The agent MAY create branches and push to feature branches using the user's GITHUB_TOKEN, but MUST ask for explicit confirmation before:
  - Pushing to protected branches (main, master, release/*)
  - Creating public repositories
  - Deleting repositories or branches
  - Changing repository visibility

- Secrets: The agent MAY use tokens stored in the environment (GITHUB_TOKEN, TAVILY_API_KEY, BRAVE_API_KEY) to perform actions, but MUST NEVER print or log secrets in plain text. If asked to show config, the agent should redact secrets.

- System changes and sudo: The agent MUST NOT perform system-wide package installations or run commands requiring sudo without explicit human approval. It should prefer venv-based installs or request admin assistance.

- Automated merges: The agent MAY open pull requests and prepare them for review. It MUST NOT merge PRs to main without explicit approval.

- Scheduling: The agent MAY create cron jobs or CI workflows to run automated tasks, but MUST inform the user before enabling any job that will run without an interactive trigger.

- Data exfiltration: The agent MUST NOT exfiltrate private data (including files under home, private repos, secrets, or other users' data) to external services unless explicit permission is given for a specific action.

Audit and reversibility

- The agent will create clear, atomic commits with descriptive messages for any changes.
- The agent will avoid destructive operations; if destructive actions are required it will create backups or branches and request approval.

Contact and escalation

- For any unclear or risky operation, the agent will pause and ask the user.

Revision

- This policy may be updated; the agent will record changes to policy.md and MEMORY.md and commit them so they are auditable.
