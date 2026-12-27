# Personal rules for Claude

## Git commits and pull requests
- Never mention AI in commit messages or PR descriptions: no `Co-Authored-By: Claude`, no "Generated with Claude Code" or similar lines.
- Do not hard-wrap commit messages at a fixed width (e.g. 72 characters). Keep each sentence whole on one line and finish thoughts in complete sentences.
- Commits are signed with an SSH key (gpg.format ssh, ~/.ssh/id_ed25519.pub); never disable signing.
- Always ask before committing and pushing, and show the full commit message in that question.
- Write files in repositories in English.
- Documentation (README, docs, guides) is always written in English; all comments in code are always written in English too.
- Use Conventional Commits v1.0.0 (https://www.conventionalcommits.org/en/v1.0.0/) for commit messages: `feat:`, `fix:`, `docs:`, `chore:`, `refactor:`, `test:` and so on. When there is a Jira ticket, use its key as the scope, e.g. `feat(CLOUD-123): ...`. A repository's own existing convention takes precedence.

## Development environments
- Never install development environments on the Mac: no language runtimes, version managers, package managers for languages, databases or project dependencies on the host (not via Homebrew, installers, `curl | sh` or global installs).
- Always run everything only through Docker (OrbStack): builds, tests, scripts, linters, dev servers and databases, using `docker run`, Docker Compose or Dev Containers.
- If something cannot run in Docker, stop and ask first instead of installing it on the host.
