# Homebrew cask for ScheduleDeck: brew install --cask orbitfig/tap/scheduledeck
# The sha256 is the digest of the notarized DMG served at dl.orbitfig.com, computed from the download.
cask "scheduledeck" do
  version "1.0.0"
  sha256 "34601aca412be1df0165de739c658af7e65c8b60cdbfd65ca581501be98bbec1"

  url "https://dl.orbitfig.com/scheduledeck/ScheduleDeck-#{version}.dmg"
  name "ScheduleDeck"
  desc "Opens Microsoft Project and Primavera P6 plans and checks every date"
  homepage "https://orbitfig.com/scheduledeck/"

  livecheck do
    url "https://dl.orbitfig.com/scheduledeck/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ScheduleDeck.app"

  zap trash: [
    "~/Library/Application Support/ScheduleDeck",
    "~/Library/Application Support/com.orbitfig.scheduledeck",
    "~/Library/Caches/com.orbitfig.scheduledeck",
    "~/Library/HTTPStorages/com.orbitfig.scheduledeck",
    "~/Library/Preferences/com.orbitfig.scheduledeck.plist",
    "~/Library/Saved Application State/com.orbitfig.scheduledeck.savedState",
  ]
end
