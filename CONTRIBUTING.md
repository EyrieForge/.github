# Contributing to Falcon

These rules apply to every repository of the Falcon project (`falcon-flow`, `falcon-mission`, …).
Each repository adds its own `CONTRIBUTING.md` for what is specific to it: how to build, which
checks to run, design documents. Where the two disagree, the repository's file wins.

## Issues first

Every change that is not a typo starts from an issue. The issue says what is wrong or missing.
The pull request says how it was solved. For a large change, agree on the approach in the issue
before writing code. Open the issue in the repository the change belongs to.

Issues are tracked on the organization project **Falcon**, which shows which repository each one
belongs to.

## Branches

The repositories follow gitflow:

| Branch | Purpose |
|--------|---------|
| `main` | Released code only. It changes only by merging `develop` (a release) or a `hotfix/…` branch through a pull request. |
| `develop` | Integration branch: the next release accumulates here. |
| `feature/…`, `fix/…`, `docs/…`, `chore/…` | Short-lived work branches cut from `develop`, named by kind, merged back through a pull request. |
| `release/…` | Optional: stabilizes a release, cut from `develop`, merged into `main` and then into `develop`. |
| `hotfix/…` | An urgent fix cut from `main`, merged into `main` and then into `develop`. |

Nobody commits to `main` or `develop` directly. Releases are tags on `main` (`v1.2.3`).

## Commits

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat(orchestrator): restart failed nodes in place
fix(kafka): close the consumer on drain
docs(readme): rewrite the quick start
```

- The subject says what changes, in the imperative, in at most 72 characters. The body says why,
  when that is not obvious.
- On a work branch, commit as you like: it is squashed when merged, so its history is not kept.
- Do not add generated footers or tool attributions, in commits or on GitHub, even where a tool
  adds them by default. You are the author of what you submit, whatever tools you used to write
  it, and you answer for every line.

## Pull requests

- One pull request per issue. The description starts with `Closes #123`, or
  `Closes EyrieForge/<repo>#123` for an issue in another repository.
- The title follows the commit convention: it becomes the subject of the commit on `develop`.
  It fits in 72 characters without the ` (#N)` GitHub appends.
- Fill in the pull request template. Delete the sections that do not apply instead of leaving
  them empty.
- Keep it small. A pull request that changes many unrelated things is split before review.

## Merging

Work branches are **squashed**: each pull request becomes one commit on `develop`, so the history
of `develop` reads as one line per change, each pointing at its issue:

```
feat(packages): package flows and nodes as .ffp (#41)

Closes #6
```

The commit's subject is the pull request's title, with its number appended by GitHub. Its body
is the pull request's description: before merging, trim it in the merge dialog to the summary,
the `Closes #…` line and any trailer the repository requires (a `Signed-off-by`, for example).

Releases (`develop` or `release/…` → `main`) and hotfixes (`hotfix/…` → `main`) are merged
with a **merge commit**, never squashed, and `main` is then merged back into `develop`. Squashing them would leave `main` and `develop`
with different commits for the same change, and every later release would conflict.

## Review

- Every pull request needs at least one approving review and passing checks before it is merged.
  The author does not merge their own pull request without a review.
- Reviewers look first for correctness, then for anything that breaks a documented contract:
  public API, file and wire formats, runtime contracts, configuration keys. Style is the
  linters' job.
- Answer every comment, with a change or with a reason. The reviewer resolves the thread.

## Coding agents

Agents follow the same rules. Their version is
[`agents/falcon-rules.md`](agents/falcon-rules.md), copied into each repository's `AGENTS.md`
because an agent reads only the repository it works in. `CLAUDE.md` and other tool-specific
files only point at `AGENTS.md`.

## Security

Do not open a public issue for a vulnerability. See `SECURITY.md`.

## License

By contributing you agree that your contribution is licensed under the repository's license.
