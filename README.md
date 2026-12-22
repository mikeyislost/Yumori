<div align="center">

<img src="https://raw.githubusercontent.com/mikeyislost/Yumori/beta/logo.png" alt="Yumori logo" width="150" height="150">

# Yumori

**Anime, movies and shows in one app. Built on AnymeX, with Stremio inside.**

[![Latest stable release](https://img.shields.io/github/v/release/mikeyislost/Yumori?display_name=tag&style=for-the-badge&label=Stable&labelColor=13101C&color=A786E2)](https://github.com/mikeyislost/Yumori/releases/latest)
[![Newest release or beta](https://img.shields.io/github/v/release/mikeyislost/Yumori?include_prereleases&display_name=tag&style=for-the-badge&label=Newest%20build&labelColor=13101C&color=FDE4CA)](https://github.com/mikeyislost/Yumori/releases)
[![Total downloads](https://img.shields.io/github/downloads/mikeyislost/Yumori/total?style=for-the-badge&label=Downloads&labelColor=13101C&color=A786E2)](https://github.com/mikeyislost/Yumori/releases)
[![MIT license](https://img.shields.io/badge/License-MIT-A786E2?style=for-the-badge&labelColor=13101C)](LICENSE)

[Status](#project-status) · [Features](#features) · [Downloads](#downloads) · [Contributing](#contributing) · [Releases](#releases) · [Credits](#credits)

</div>

Yumori (formerly **AnymeX+**) is a personal build of [AnymeX](https://github.com/RyanYuuki/AnymeX) with [Stremio](https://www.stremio.com/) accounts, addons and library sync built in. It runs on iPhone, iPad and Windows, with companion apps for TVs.

> [!IMPORTANT]
> Yumori is unofficial and is not affiliated with AnymeX or Stremio. It does not host or provide any content. Streams come from the addons and extensions you add yourself.

## Project status

*As of December 21, 2026.*

| Channel | Version | Name in the app | What to expect |
|---|---|---|---|
| **Stable** | [v1.1.3](https://github.com/mikeyislost/Yumori/releases/tag/v1.1.3) | AnymeX+ | The last stable release before the rename |
| **Beta** | [v2.0.0-beta+1](https://github.com/mikeyislost/Yumori/releases/tag/v2.0.0-beta%2B1) | Yumori β | The new name and design; may have bugs |

The Yumori name reaches the stable app with v2.0.0. App IDs are not changing, so that release will update AnymeX+ in place.

### Supported platforms

| Platform | Status | Requirements |
|---|---|---|
| **iPhone and iPad** | Stable and beta | iOS or iPadOS 15.0 or later, and a sideloading app |
| **Windows** | Stable and beta | 64-bit Windows |
| **LG TV: web app** | Included with stable and beta releases; still labeled a test build | webOS, with Homebrew Channel or webOS Dev Manager |
| **LG TV: full app** | Work in progress, test build | webOS, with Homebrew Channel. Tested on webOS 26 |
| **Samsung TV** | Work in progress, first test build, not yet confirmed on a TV | Built for 2021 and later models (Tizen 6.0). Must be re-signed for your TV |

The Android, Linux and macOS folders in this repository come from AnymeX. Yumori does not publish builds for those platforms.

## Features

### Available in stable

- **Stremio:** sign in to use your addons, catalogs, library and Continue Watching.
- **Tracking:** AniList, MyAnimeList and Simkl, with watch progress synced between Stremio and your anime trackers.
- **One Home and Library:** anime, movies and shows together, with rows you can reorder, restyle or hide.
- **For You:** recommendations based on your history, lists and Like, Love or Dislike ratings.
- **Player:** skip intros, recaps and credits where timings exist, and get an Up Next card for the next episode.
- **Casting:** Chromecast and DLNA, plus AirPlay on iPhone.
- **TV remote:** pair with the LG web app to play on the TV and use your phone as the remote.
- **Windows extras:** mini player, external player support and in-app updates.
- **AnymeX features:** extensions, comments and Discord status.
- **Self Test:** checks the app from Settings and saves a report.

### In beta

These are in v2.0.0-beta+1 and planned for v2.0.0:

- The Yumori name, icon and redesigned interface.
- **Browse**, which groups lists, genres and streaming services across anime, movies and shows.
- A single search for anime, movies and series.
- A Featured banner on Home that mixes anime with movies and shows.
- Sending your logins from the phone or PC to the full LG TV app.

Manga and novel features are hidden in the beta for now.

### Work in progress

- **Full LG TV app:** the complete Yumori interface, designed for a TV remote.
- **Samsung TV app:** the same TV interface for Tizen. Switching audio tracks and showing embedded subtitles are not expected to work yet.

## Downloads

### iPhone and iPad

Add a source to your sideloading app, then install from it. Updates arrive through the same source.

| Channel | Open in | Source URL |
|---|---|---|
| **Stable** | [Feather](https://intradeus.github.io/http-protocol-redirector?r=feather://source/https://github.com/mikeyislost/Yumori/releases/latest/download/source.json) · [AltStore](https://intradeus.github.io/http-protocol-redirector?r=altstore://source?url=https://github.com/mikeyislost/Yumori/releases/latest/download/source.json) · [SideStore](https://intradeus.github.io/http-protocol-redirector?r=sidestore://source?url=https://github.com/mikeyislost/Yumori/releases/latest/download/source.json) | `https://github.com/mikeyislost/Yumori/releases/latest/download/source.json` |
| **Beta** | [Feather](https://intradeus.github.io/http-protocol-redirector?r=feather://source/https://raw.githubusercontent.com/mikeyislost/Yumori/feather/source-beta.json) · [AltStore](https://intradeus.github.io/http-protocol-redirector?r=altstore://source?url=https://raw.githubusercontent.com/mikeyislost/Yumori/feather/source-beta.json) · [SideStore](https://intradeus.github.io/http-protocol-redirector?r=sidestore://source?url=https://raw.githubusercontent.com/mikeyislost/Yumori/feather/source-beta.json) | `https://raw.githubusercontent.com/mikeyislost/Yumori/feather/source-beta.json` |

You can also download the unsigned `.ipa` from [Releases](https://github.com/mikeyislost/Yumori/releases) and sign it yourself.

### Windows

1. Open the [latest stable release](https://github.com/mikeyislost/Yumori/releases/latest), or pick a beta from [all releases](https://github.com/mikeyislost/Yumori/releases).
2. Download one of these:
   - **Installer:** the file ending in `Windows-Setup.exe`.
   - **Portable:** the file ending in `Windows-Portable.zip`. Unzip it and open `anymex.exe`.
3. If SmartScreen warns you, choose **More info → Run anyway**.

The app checks for updates when it starts.

### LG TV

In Homebrew Channel, go to **Settings → Add repository** and add one of these URLs. Root access is not required.

| App | Repository URL |
|---|---|
| **Web app, stable** (AnymeX+ TV) | `https://github.com/mikeyislost/Yumori/releases/latest/download/webos.json` |
| **Web app, beta** (Yumori TV) | `https://raw.githubusercontent.com/mikeyislost/Yumori/feather/webos-beta.json` |
| **Full app, test build** (Yumori) | `https://github.com/mikeyislost/Yumori/releases/download/tv-flutter-test/webos-flutter-test.json` |

The stable and beta web apps share an app ID, so installing one replaces the other. The full app installs separately. The full app's repository also lists two small diagnostic apps, which you can ignore.

### Samsung TV

Download `Yumori-Samsung-TV.tpk` from the [Samsung test release](https://github.com/mikeyislost/Yumori/releases/tag/tv-tizen-test). Before installing it, turn on Developer Mode on the TV and re-sign the package with a Samsung certificate that covers your TV.

### Stable and beta side by side

On iPhone, iPad and Windows, the beta is a separate app with its own sign-ins and library, so you can keep both installed.

> [!CAUTION]
> Beta and test builds may be unstable.

<details>
<summary><strong>App IDs</strong></summary>

These IDs stay the same so that updates install over existing copies. Some still use the old name on purpose.

| App | ID |
|---|---|
| iOS, stable | `com.mikeyislost.anymexstremio` |
| iOS, beta | `com.mikeyislost.anymexstremio.beta` |
| LG TV, web app | `com.mikeyislost.anymexplus.tv` |
| LG TV, full app | `com.mikeyislost.anymexplus.fluttertv` |
| Samsung TV | `com.mikeyislost.yumori.tv` |

</details>

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before you start. In short:

- Send every change as a pull request to `beta`, not `main`.
- Start from the latest `beta`, and name your branch `fix/…`, `feat/…` or `tv/…`.
- Keep each pull request to one fix or feature, and ask before starting anything big.
- Leave version numbers, tags, app IDs, the release workflow, `source.json` and repository secrets alone.
- Leave the manga and novel features hidden.
- Fill in the pull request checklist and say what you tested on.

The maintainer reviews and squash-merges each pull request once its builds pass.

[DEVELOPMENT.md](DEVELOPMENT.md) covers local setup and is inherited from AnymeX. The project uses Flutter 3.41.6. [ANYMEXPLUS.md](ANYMEXPLUS.md) lists what this project changes in AnymeX.

## Releases

The maintainer handles all releases. Merged changes go out in a beta first, then in the next stable release.

| Channel | Version format | Example |
|---|---|---|
| **Stable** | `vX.Y.Z`, single digits only | `v2.0.0` |
| **Beta** | `vX.Y.Z-beta+N` | `v2.0.0-beta+1` |

<details>
<summary><strong>Maintainer notes: release automation</strong></summary>

| Action | Result |
|---|---|
| Push to `beta` | Publishes a beta pre-release and updates the beta sources |
| Run **Actions → Ship beta as release** | Merges `beta` into `main`, then builds and publishes the stable release |
| Push to `main` | Publishes a stable release |

Pushes that change only Markdown files do not start a build.

> [!WARNING]
> Merging a pull request counts as a push. Merge code into `beta` only: merging it into `main` publishes a stable release and skips the beta.

A release is published only if the code checks and the iOS build pass. If the Windows or LG web app build fails, the release goes out without those files.

**Building from a fork:** AniList sign-in needs an [AniList API client](https://anilist.co/settings/developer) with the redirect URL `anymex://callback`. Add these under **Settings → Secrets and variables → Actions**:

- **For AniList:** `AL_CLIENT_ID` and `AL_CLIENT_SECRET`
- **Optional:** `MAL_CLIENT_ID`, `MAL_CLIENT_SECRET`, `SIMKL_CLIENT_ID`, `SIMKL_CLIENT_SECRET` and `TMDB_API_KEY`

</details>

## Credits

- **[AnymeX](https://github.com/RyanYuuki/AnymeX)** by Ryan (RyanYuuki) and contributors is the app Yumori is built on. It is used under the MIT License; see [LICENSE-AnymeX.md](LICENSE-AnymeX.md).
- **[stremio-core](https://github.com/Stremio/stremio-core)** was the reference for how Stremio's library and watched state work.
- **Commentum**, AnymeX's comment service, powers comments.

Yumori is a personal project built with Claude Code. The maintainer is not a programmer and started it to combine the two apps for personal use.

## License

Yumori is released under the [MIT License](LICENSE). AnymeX's original copyright and license notice is kept in [LICENSE-AnymeX.md](LICENSE-AnymeX.md). Bundled packages in [`packages/`](packages) keep their own licenses.
