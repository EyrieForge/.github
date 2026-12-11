# EyrieForge/.github

Rules and templates shared by every Falcon repository.

| File | For | Used how |
|------|-----|----------|
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | People | GitHub links it from every repository that has no `CONTRIBUTING.md` of its own. Repositories that have one link here for the shared rules. |
| [`PULL_REQUEST_TEMPLATE.md`](PULL_REQUEST_TEMPLATE.md) | People | Default pull request description for every repository without its own template. |
| [`agents/falcon-rules.md`](agents/falcon-rules.md) | Coding agents | Agents read only the repository they work in, so this section is copied into each repository's `AGENTS.md` between the `falcon-rules` markers. Each repository carries a copy of [`scripts/check-falcon-rules.sh`](scripts/check-falcon-rules.sh), which reports a section that has drifted and, with `--fix`, refreshes it. |

To change a shared rule, open a pull request here, then run `scripts/check-falcon-rules.sh --fix`
in each repository and open a pull request there.
