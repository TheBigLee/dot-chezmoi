# jj cheatsheet (git → jj)

## Setup per repo
    jj git init --colocate          # existing git repo, keep .git working
    jj git clone --colocate URL     # fresh clone

## Core model
- Working copy IS a commit (`@`). No staging area, no `git add`.
- Every file change auto-snapshots on next `jj` command.
- Change ID (stable, e.g. `uqllztyx`) vs commit hash (changes on rewrite).
- Anything mutable can be rewritten; descendants auto-rebase.
- `jj undo` / `jj op restore <op>` undoes ANY command.

## Command map
| git | jj |
|---|---|
| `git status` (`st`, `s`) | `jj st` |
| `git log --graph` (`lg`, `ol`) | `jj l` (your stack) / `jj la` (all) |
| `git add -A && git commit -m X` | `jj commit -m X` |
| `git commit -s` (`ci`) | `jj commit` (Signed-off-by auto via `templates.commit_trailers`) |
| `git commit --amend` | `jj describe` (msg) / just edit files (content) |
| `git checkout -b foo` | `jj new <base>` then `jj bookmark create foo -r @` |
| `git checkout <rev>` | `jj new <rev>` (new child) or `jj edit <rev>` (edit in place) |
| `git diff` | `jj diff` |
| `git diff --staged` | n/a (no index) |
| `git stash` | `jj new` (leave work in its own commit) |
| `git rebase -i --autosquash` (`ri`) | `jj squash` / `jj absorb` / `jj rebase -d X` |
| `git commit --fixup` + rebase (`fix`) | `jj absorb` (auto-routes hunks to right commit) |
| `git commit --squash` (`squ`) | `jj squash --into <rev>` |
| `git reset HEAD` (`unstage`) | n/a |
| `git pull --rebase` (`pp`) | `jj git fetch` then `jj rebase -d main@origin` |
| `git push` | `jj git push` (pushes bookmarks) |
| `git push --force-with-lease` (`yolopush`) | `jj git push` (already lease-safe) |
| `git branch` | `jj bookmark list` |
| `git cherry-pick` | `jj duplicate -d <dest>` |
| `git bisect` | `jj bisect` / fall back to git |
| `git blame` | `jj file annotate <path>` |

## Daily loop
    jj git fetch
    jj new main@origin          # start work
    ...edit files...
    jj describe -m "feat: x"    # name it
    jj new                      # start next commit on top
    jj tug                      # move nearest bookmark to @-
    jj git push

## Fixing history
    jj squash                   # move @ changes into parent
    jj squash -i                # interactive hunk picker
    jj split                    # split commit in two
    jj absorb                   # spread @ changes into ancestors that touched those lines
    jj rebase -r <rev> -d <dst> # move one commit
    jj rebase -s <rev> -d <dst> # move subtree
    jj edit <rev>               # go work inside an old commit directly

## Conflicts
Conflicts are RECORDED in commits — rebase never stops.
    jj st            # shows conflicted commits
    jj new <conflicted>; fix files; jj squash

## Sign-off (DCO)
`templates.commit_trailers = "format_signed_off_by_trailer(self)"` in
`~/.config/jj/config.toml` adds `Signed-off-by:` to EVERY commit description,
including `-m`. Idempotent — re-describing does not duplicate it.
Skip once: `jj commit --config templates.commit_trailers='' -m X`

## Gotchas
- Git hooks (`core.hookspath = ~/.git-hooks`) do NOT run under jj. Run them
  manually or commit via `git` in a colocated repo when a hook matters.
- Bookmarks don't auto-follow new commits (unlike git branches) — use `jj tug`.
- `jj git push` only pushes bookmarks, never `@`.
- `.gitignore` respected; `jj file untrack` for already-tracked files.
- Large untracked dirs get snapshotted — keep .gitignore tight.
