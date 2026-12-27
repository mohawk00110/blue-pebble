# A tour of this repository

This repository is a small practice space. Everything in it is harmless test data about pebbles. Each stop below says where to click, what a stranger would see if the repository were public, and what protects it.

To see it as a stranger would, open a private browser window and go to the repository's page without signing in. Anything you see signed in but not there is visible only to you.

## 1. Files and branches

- **Where:** the Code tab, and the branch menu above the file list.
- **What's here:** `main`. New work goes on its own branch first, and a branch name is visible to anyone, so keep names plain.
- **A stranger sees:** every file on every branch, not only `main`.
- **What protects it:** delete branches you don't need before going public, and keep secrets out of every branch.

## 2. Commit history

- **Where:** the clock icon with the commit count, above the file list.
- **A stranger sees:** every commit, its message, and the name and email of whoever made it. Adding `.patch` to the end of a commit's address shows the raw email.
- **What protects it:** commits here use a private GitHub noreply address. The secret scan reads the whole history, not only the latest files.

## 3. Issues

- **Where:** the Issues tab.
- **What's here:** nothing yet. A good first exercise is to open one yourself, for example "Show the average pebble size".
- **A stranger sees:** every issue, open and closed, and every comment. Anyone with an account could open a new one.
- **What protects it:** issues can be turned off in Settings until you want them. The templates in `.github/ISSUE_TEMPLATE` shape what people write.

## 4. Labels and milestones

- **Where:** Issues tab, then the Labels and Milestones buttons.
- **What's here:** GitHub's default labels. Try adding one of your own, like `pebble`, and a milestone, like `v0.1`.
- **A stranger sees:** all of them.

## 5. Pull requests in every state

- **Where:** the Pull requests tab. Use the Open and Closed filters.
- **What's here:** none yet. Open your first one by making a branch, changing a line in `notes.txt` and choosing **Compare & pull request**. Writing "Fixes #1" in the description closes issue #1 when it merges.
- **A stranger sees:** every pull request, its comments, its changes and its branch name, forever. This is why branch names here are plain.
- **What protects it:** a pull request must pass the checks before it can merge, and CODEOWNERS sends every change to the owner for review, except the files that Dependabot keeps up to date.
- **Note:** GitHub doesn't let an author approve their own pull request or request changes on it, so your own reviews can only be comments. On a real project, a second person does that.

## 6. Actions: checks and their logs

- **Where:** the Actions tab, or the checks list at the bottom of any pull request.
- **What's here:** the `checks` workflow runs four jobs: `hello` (prints a greeting), `lint` (the Python files compile and have no trailing spaces), `tests`, and `secrets-scan` (reads the full history for leaked passwords or keys). A second workflow turns on auto-merge for Dependabot security fixes.
- **A stranger sees:** the workflow files and the full log of every run.
- **What protects it:** each workflow starts with read-only permissions, actions are pinned to an exact version, and checkouts don't keep their access token. Secrets are masked in logs, and these workflows use none.

## 7. Security files

| File | What it does |
| --- | --- |
| `SECURITY.md` | Tells people to report problems privately, not in a public issue. |
| `.github/CODEOWNERS` | Makes the owner the reviewer for every change, except the files that Dependabot updates. |
| `.github/dependabot.yml` | Checks weekly for updates to the actions and tools used here. |
| `.gitignore` | Keeps local files, like `.env`, from being committed by accident. |
| `LICENSE` | Says how others may use the code (Apache-2.0). |
| `CONTRIBUTING.md` | Explains how to propose a change. |

## 8. Releases and tags

- **Where:** Releases, on the right side of the Code tab.
- **What's here:** none yet. A later exercise: publish `v0.1.0` with short notes and attach `pebbles.txt`.
- **A stranger sees:** every release, its notes and its files, and can download them.
- **What protects it:** release immutability, so a published release can't be quietly changed later.

## 9. Forks, stars and Insights

- **Where:** top right of the repository page, and the Insights tab.
- **A stranger sees:** how many forks and stars there are, and the contributor graphs.
- **Owner-only:** Insights > Traffic, which shows visitors and where they came from.
- **Remember:** a fork is a copy someone else keeps. It stays even if the repository goes private again.

## 10. Text outside the code

- **Where:** the description and comments on every issue and pull request.
- **A stranger sees:** all of it, open or closed, forever. Pull requests can't be deleted.
- **What to take from it:** read every description and comment before a repository goes public, not only the files.

## 11. Owner-only, even when public

- The Security tab's alerts (Dependabot, secret scanning, code scanning).
- Settings, secrets and private vulnerability reports.
- Traffic.
