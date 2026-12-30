<div align="center">

<img src="https://raw.githubusercontent.com/JayPrIO/picassio-app/master/docs/images/icon.png" width="96" alt="Picassio app icon">

# Homebrew tap for Picassio

**[Picassio](https://github.com/JayPrIO/picassio-app)** is a free, open-source photo viewer for Mac, inspired by Google's Picasa Photo Viewer.<br>Open one photo and browse the whole folder.

<img src="https://raw.githubusercontent.com/JayPrIO/picassio-app/master/docs/images/viewer.png" width="720" alt="Picassio showing a photo in a window, with thumbnails and controls below it">

</div>

## Install

Needs macOS 15 or later.

```bash
brew install --cask jayprio/picassio/picassio
```

> [!IMPORTANT]
> **macOS blocks Picassio the first time you open it**, because the app isn't notarized by Apple. Open it once and click **Done**. Then go to **System Settings > Privacy & Security** and click **Open Anyway**.

## Try a test version

| You get | Install |
|---|---|
| **Beta:** the next version, almost finished | `brew install --cask jayprio/picassio/picassio@beta` |
| **Canary:** every change as soon as it's built, so things can break | `brew install --cask jayprio/picassio/picassio@canary` |

You can have one at a time, and it keeps your settings. If you already have Picassio, remove it first with `brew uninstall --cask picassio`. While there's no newer test version, both install the current release.

## Update or remove

For a test version, use `picassio@beta` or `picassio@canary` instead of `picassio`.

```bash
brew upgrade --cask picassio
```

```bash
brew uninstall --zap --cask picassio
```

`--zap` also removes Picassio's settings. Your photos are never touched.

## Links

- [Features and screenshots](https://github.com/JayPrIO/picassio-app#readme)
- [Documentation](https://picassio.apps.jaypr.io/)
- [Report a problem](https://github.com/JayPrIO/picassio-app/issues)

<details>
<summary>How this tap stays current</summary>
<br>

The **Update casks** workflow checks for new versions every hour and fills in each version and checksum. GitHub pauses it after 60 days without a commit here. To turn it back on, open **Actions > Update casks** and click **Enable workflow**.
</details>



