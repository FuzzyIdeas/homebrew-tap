cask "keylume" do
  version "2.4.3"
  sha256 "4e1743194a34aa95a2cb7f4201ca5796cb4a63ea96362642a82430f4775bb210"

  url "https://files.lowtechguys.com/releases/Keylume-#{version}.dmg"
  name "Keylume"
  desc "On-screen keyboard that lights up pressed keys"
  homepage "https://lowtechguys.com/keylume/"

  livecheck do
    url "https://files.lowtechguys.com/keylume/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Keylume.app"
  binary "#{appdir}/Keylume.app/Contents/Helpers/KeylumeCLI", target: "keylume"

  uninstall quit: "com.lowtechguys.Keylume"

  zap trash: [
    "~/.local/bin/keylume",
    "~/Library/Application Scripts/com.lowtechguys.Keylume",
    "~/Library/Caches/com.lowtechguys.Keylume",
    "~/Library/Containers/com.lowtechguys.Keylume",
    "~/Library/HTTPStorages/com.lowtechguys.Keylume",
    "~/Library/HTTPStorages/com.lowtechguys.Keylume.binarycookies",
    "~/Library/Logs/Keylume",
    "~/Library/Preferences/com.lowtechguys.Keylume.plist",
    "~/Library/WebKit/com.lowtechguys.Keylume",
  ]
end
