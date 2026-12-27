# Homebrew cask for ConsoleDeck: brew install --cask orbitfig/tap/consoledeck
# The sha256 is the digest of the notarized DMG served at dl.orbitfig.com, computed from the download.
cask "consoledeck" do
  version "1.0.0"
  sha256 "7ad84361ba6ce066d2adb8f9dbe14fa637758c241b2fb5c4b0f858e65ba3d737"

  url "https://dl.orbitfig.com/consoledeck/ConsoleDeck-#{version}.dmg"
  name "ConsoleDeck"
  desc "Panel for a terminal's pictures and changed files, with its windows on the phone"
  homepage "https://orbitfig.com/consoledeck/"

  livecheck do
    url "https://dl.orbitfig.com/consoledeck/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ConsoleDeck.app"

  zap trash: [
    "~/.consoledeck",
    "~/Library/Caches/com.orbitfig.consoledeck",
    "~/Library/HTTPStorages/com.orbitfig.consoledeck",
    "~/Library/Preferences/com.orbitfig.consoledeck.plist",
  ]

  caveats <<~EOS
    ConsoleDeck adds one line to ~/.zshrc when you connect a terminal.
    Take it out with the button in its Settings before you uninstall.
    A line left behind does nothing.
  EOS
end
