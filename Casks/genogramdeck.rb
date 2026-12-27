# Homebrew cask for GenogramDeck: brew install --cask orbitfig/tap/genogramdeck
# The sha256 is the digest of the notarized DMG served at dl.orbitfig.com, computed from the download.
# zap leaves ~/Library/Application Support/GenogramDeck alone: the families a person has drawn are in it.
cask "genogramdeck" do
  version "1.0.1"
  sha256 "6abc613c2dcf09de8184088aaf176d2acb46e362b82f133d919bf100babba90d"

  url "https://dl.orbitfig.com/genogramdeck/GenogramDeck-#{version}.dmg"
  name "GenogramDeck"
  desc "Genogram maker that arranges the family with the fewest crossing lines"
  homepage "https://orbitfig.com/genogramdeck/"

  livecheck do
    url "https://dl.orbitfig.com/genogramdeck/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "GenogramDeck.app"

  zap trash: [
    "~/Library/Caches/com.orbitfig.genogramdeck",
    "~/Library/HTTPStorages/com.orbitfig.genogramdeck",
    "~/Library/Preferences/com.orbitfig.genogramdeck.plist",
  ]
end
