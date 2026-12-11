## Falcon contribution rules

These rules are shared by every Falcon repository. The source is
https://github.com/EyrieForge/.github/blob/main/agents/falcon-rules.md; do not edit this
section here, change the source and copy it.

- Start from an issue. Every change except a typo fix has one; mention it in the pull request.
- Never commit or push to `main` or `develop`. Cut a branch from `develop` named by kind:
  `feature/…`, `fix/…`, `docs/…`, `chore/…`. An urgent fix to a release is `hotfix/…`, cut
  from `main`.
- Commit messages follow Conventional Commits: `type(scope): subject`, imperative, at most 72
  characters, a body saying why when it is not obvious.
- Do not add tool attributions anywhere: no `Co-Authored-By` trailers for tools, no "generated
  with" footers, no mention of agents or models in commits, pull requests, issues or comments.
  A review you ran is reported as review findings, nothing more.
- Open a pull request into `develop` (a hotfix into `main`) and fill in the template. The title
  follows the commit convention; the description starts with `Closes #<issue>`. Delete template
  sections that do not apply.
- Pull requests into `develop` are squash-merged: the title becomes the commit subject and
  `Closes #<issue>` stays in its body. Releases (`develop` → `main`) and hotfixes are merged
  with a merge commit, never squashed.
- Every pull request is reviewed before it is merged. Do not merge a pull request yourself
  unless the person you work for tells you to.
- Ask before changing anything on GitHub other than your own branches and pull requests:
  issues, projects, labels, repository or organization settings.
- Never force-push a branch someone else may have built on, and never force-push `main` or
  `develop` without the explicit consent of the person you work for.
- Rules specific to this repository follow this section and the repository's CONTRIBUTING.md.
  Where they disagree with this section, they win.
