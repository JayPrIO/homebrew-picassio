cask "picassio@canary" do
  version "1.0.1-stable.3"
  sha256 "24a769821306b6836bfa366ff4a8c553bc7d7b17735eeebf9409fe9dffd69932"

  url "https://github.com/JayPrIO/picassio-app/releases/download/#{version}/Picassio-#{version}.zip"
  name "Picassio"
  desc "Photo viewer and editor in the spirit of Picasa"
  homepage "https://picassio.apps.jaypr.io/"

  livecheck do
    skip "update.sh picks the newest test version"
  end

  conflicts_with cask: [
    "jayprio/picassio/picassio",
    "jayprio/picassio/picassio@beta",
  ]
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
