# Contributing to Yumori

Thanks for helping out! All changes go into `main` through pull requests (PRs). Nobody pushes to `main` directly.

## How to send a change

1. **Fork** this repo, or work on a branch here if you have collaborator access.
2. **Sync first.** Before starting something new, click **Sync fork** on GitHub (or pull the latest `main`), so you aren't building on old code.
3. **Make a branch** for each change, named by what it does:
   - `fix/short-description` for bug fixes (e.g. `fix/pip-fullscreen-player`)
   - `feat/short-description` for new features (e.g. `feat/long-press-watch-progress`)
   - `tv/short-description` for LG webOS or Samsung Tizen TV work
4. **Commit and push** to your branch.
5. **Open a PR** against `main` and fill in the checklist below.

## Keep PRs small

- One fix or feature per PR. Split up big work.
- Leave formatting-only changes and renames out of feature PRs.
- If the plan is big (new tab, new platform, redesign), open an issue or ask first. That way nobody builds something that won't get merged.

## Things not to change in a PR

- **Version numbers and tags.** The maintainer handles releases. Versions are `vX.Y.Z` with single digits only, and betas are `vX.Y.Z-beta+N`.
- **App IDs / bundle IDs.** They stay the same so Yumori updates in place over AnymeX+.
- **Release workflow, Feather `source.json`, and repo secrets.** Ask first.
- **Manga / novel features.** These are hidden on purpose for now, so don't turn them back on.

## Builds

GitHub Actions builds iOS, Windows and the TV apps on every PR. A PR only gets merged once its builds pass. On a first PR from a fork, the maintainer may have to approve the run before it starts.

If you can, test on the platform you changed (iPhone via Feather, Windows `.exe`, LG or Samsung TV) and say what you tested in the PR.

## Merging

- The maintainer reviews every PR and may ask for changes. Push more commits to the same branch and they'll show up in the PR.
- PRs are **squash-merged**, so each one lands on `main` as a single commit.
- Merged changes go out in a **beta** first, then into the next stable release.
- If GitHub shows merge conflicts, sync with `main` and fix them on your branch.

## PR checklist

Copy this into your PR description:

```
**What this changes:**

**Why:**

**Platforms affected:** iOS / Windows / LG TV / Samsung TV

**Tested on:**

- [ ] One fix or feature only
- [ ] Builds pass
- [ ] No version, app ID or release workflow changes
```
