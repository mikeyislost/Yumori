# Contributing to Yumori

Thanks for helping out! All changes go into `beta` through pull requests (PRs). `main` holds the stable release: it only changes when a beta ships, apart from documentation updates.

## How to send a change

1. **Fork** this repo (untick **Copy the `main` branch only**, so you get `beta` too), or work on a branch here if you have collaborator access.
2. **Sync first.** Before starting something new, switch to `beta` and click **Sync fork** on GitHub (or pull the latest `beta`), so you aren't building on old code.
3. **Make a branch from `beta`** for each change, named by what it does:
   - `fix/short-description` for bug fixes (e.g. `fix/pip-fullscreen-player`)
   - `feat/short-description` for new features (e.g. `feat/long-press-watch-progress`)
   - `tv/short-description` for LG webOS or Samsung Tizen TV work
4. **Commit and push** to your branch.
5. **Open a PR** against `beta` and fill in the checklist below. GitHub suggests `main` by default, so change the base branch.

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

GitHub Actions checks the code and builds iOS, Windows and the LG web app on every PR into `beta` that changes more than Markdown files. The full LG app and the Samsung app aren't built on PRs, so say in the PR if you changed them. A PR only gets merged once its builds pass. On a first PR from a fork, the maintainer may have to approve the run before it starts. Builds from forks don't include the app's API keys, so AniList, MyAnimeList and Simkl sign-in won't work in them.

If you can, test on the platform you changed (iPhone via Feather, Windows `.exe`, LG or Samsung TV) and say what you tested in the PR.

## Merging

- The maintainer reviews every PR and may ask for changes. Push more commits to the same branch and they'll show up in the PR.
- PRs are **squash-merged**, so each one lands on `beta` as a single commit.
- Merging into `beta` publishes a new **beta**. The maintainer later ships the beta as the next stable release.
- If GitHub shows merge conflicts, sync with `beta` and fix them on your branch.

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
