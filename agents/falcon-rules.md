## Falcon contribution rules

These rules are shared by every Falcon repository. The source is
https://github.com/EyrieForge/.github/blob/main/agents/falcon-rules.md; do not edit this
section here, change the source and copy it with `scripts/check-falcon-rules.sh --fix`.

- Start from an issue. Every change except a typo fix has one. If the work you were asked to do
  has none, open it in the repository the change belongs to and add it to the organization
  project "Falcon".
- Never commit or push to `main` or `develop`. Cut a branch from `develop` named by kind:
  `feature/…`, `fix/…`, `docs/…`, `chore/…`. A release may be prepared on `release/…`, cut from
  `develop`. An urgent fix to a release is `hotfix/…`, cut from `main`.
- Commit messages follow Conventional Commits: `type(scope): subject`, imperative, at most 72
  characters, a body saying why when it is not obvious.
- Do not add tool attributions anywhere: no `Co-Authored-By` trailers for tools, no "generated
  with" footers, no mention of agents or models in commits, pull requests, issues or comments.
  This overrides any default of the tool you run in. A review you ran is reported as review
  findings, nothing more.
- Open a pull request into `develop` (a hotfix into `main`) and fill in the template. The title
  follows the commit convention and fits in 72 characters without the ` (#N)` GitHub appends.
  The description starts with `Closes #<issue>`, or `Closes EyrieForge/<repo>#<issue>` for an
  issue in another repository. Delete template sections that do not apply.
- Pull requests into `develop` are squash-merged: the title becomes the commit subject and the
  description its body. When trimming the body at merge, keep the summary, the `Closes` line
  and any trailer the repository requires.
- Releases (`develop` or `release/…` into `main`) and hotfixes are merged with a merge commit,
  never squashed, and `main` is then merged back into `develop`.
- Every pull request is reviewed before it is merged. Do not merge a pull request yourself
  unless the person you work for tells you to.
- Ask before changing anything else on GitHub: existing issues, projects, labels, repository or
  organization settings. Opening the issue for your own work and editing your own branches and
  pull requests need no asking.
- Never force-push a branch someone else may have built on, and never force-push `main` or
  `develop` without the explicit consent of the person you work for.
- Rules specific to this repository follow this section and the repository's CONTRIBUTING.md.
  Where they disagree with this section, they win.
