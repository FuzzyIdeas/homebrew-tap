cask "music-decoy" do
  version "1.3"
  sha256 "14132d0a14057e3288f8c4446829e15daa512c17e8e85d5d4e396c3722ef128f"

  url "https://github.com/FuzzyIdeas/MusicDecoy/releases/download/v#{version}/MusicDecoy.zip"
  name "Music Decoy"
  desc "Music app blocker utility"
  homepage "https://lowtechguys.com/musicdecoy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Music Decoy.app"

  # The app has no window or menu to quit it from, so the uninstall stops it.
  # Its bundle ID is com.apple.Music, which rules out `uninstall quit:` (that
  # would quit Apple Music too), so the process is stopped by its own name.
  uninstall script: {
    executable:   "/usr/bin/pkill",
    args:         ["-x", "Music Decoy"],
    must_succeed: false,
  }

  zap trash: "~/Library/Preferences/com.lowtechguys.MusicDecoy.plist"
end
