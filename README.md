# Homebrew tap for Picassio

[Picassio](https://github.com/JayPrIO/picassio-app) is a Picasa-style photo viewer for macOS 15 or later.

```bash
brew install --cask jayprio/picassio/picassio
```

macOS blocks Picassio the first time you open it. [Here is how to allow it, and how to update or remove it](https://jayprio.github.io/picassio-app/install/).

## How it stays current

The **Update cask** workflow checks for a new release every hour and fills in the version and checksum. The checksum is all zeros until the first release, so nothing can be installed before then.

GitHub pauses the hourly check after 60 days without a commit here. To turn it back on, open **Actions > Update cask** and click **Enable workflow**.
