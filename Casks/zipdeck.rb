# Homebrew cask for ZipDeck (draft: goes to the public homebrew-tap repo as Casks/zipdeck.rb only with Görkem's yes).
#   brew install --cask orbitfig/tap/zipdeck
# The sha256 is the digest of the notarized DMG on dl.orbitfig.com:
#   shasum -a 256 dist/ZipDeck-<version>.dmg
cask "zipdeck" do
  version "1.0.1"
  sha256 "7429f68c77d053748e652991af259d4c84bfa30c79d47c1a2b899ed98275d825"

  url "https://dl.orbitfig.com/zipdeck/ZipDeck-#{version}.dmg"
  name "ZipDeck"
  desc "Archive browser and creator: zip, RAR, 7z, tar and more"
  homepage "https://orbitfig.com/zipdeck/"

  livecheck do
    url "https://dl.orbitfig.com/zipdeck/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "ZipDeck.app"

  zap trash: [
    "~/Library/Application Scripts/com.orbitfig.zipdeck.finder",
    "~/Library/Application Scripts/com.orbitfig.zipdeck.quicklook",
    "~/Library/Caches/com.orbitfig.zipdeck",
    "~/Library/Containers/com.orbitfig.zipdeck.finder",
    "~/Library/Containers/com.orbitfig.zipdeck.quicklook",
    "~/Library/Group Containers/R9WY247JU6.com.orbitfig.zipdeck",
    "~/Library/HTTPStorages/com.orbitfig.zipdeck",
    "~/Library/Preferences/com.orbitfig.zipdeck.plist",
  ]
end
