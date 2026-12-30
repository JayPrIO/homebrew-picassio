cask "picassio" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/JayPrIO/picassio-app/releases/download/#{version}/Picassio-#{version}.zip"
  name "Picassio"
  desc "Photo viewer and editor in the spirit of Picasa"
  homepage "https://jayprio.github.io/picassio-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Picassio.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.picassio.picassio.sfl*",
    "~/Library/Caches/com.picassio.Picassio",
    "~/Library/HTTPStorages/com.picassio.Picassio",
    "~/Library/Preferences/com.picassio.Picassio.plist",
    "~/Library/Saved Application State/com.picassio.Picassio.savedState",
  ]

  caveats <<~EOS
    Picassio isn't notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and
    click Open Anyway.
  EOS
end
