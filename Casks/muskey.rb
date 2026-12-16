cask "muskey" do
  version "2.1.0"
  sha256 "2d53f52f7a21706f1fafb736bc3fdc27022e596837022e52fd969763a1a1fb61"

  url "https://files.lowtechguys.com/releases/Muskey-#{version}.dmg"
  name "Muskey"
  desc "Detect and change the key of playing music"
  homepage "https://lowtechguys.com/muskey/"

  livecheck do
    url "https://files.lowtechguys.com/muskey/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Muskey.app"
  binary "#{appdir}/Muskey.app/Contents/Helpers/muskey", target: "muskey"

  uninstall quit: "com.lowtechguys.Muskey"

  zap trash: [
    "~/.local/bin/muskey",
    "~/Library/Application Support/Muskey",
    "~/Library/Caches/com.lowtechguys.Muskey",
    "~/Library/Caches/SentryCrash/Muskey",
    "~/Library/HTTPStorages/com.lowtechguys.Muskey",
    "~/Library/HTTPStorages/com.lowtechguys.Muskey.binarycookies",
    "~/Library/Preferences/com.lowtechguys.Muskey.plist",
    "~/Library/WebKit/com.lowtechguys.Muskey",
  ]
end
