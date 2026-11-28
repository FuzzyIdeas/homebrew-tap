cask "muskey" do
  version "1.3.0"
  sha256 "cc9be34ec600dca0f8c32d7f3f15281dbe904697d333388648046eb4e7984cad"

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
    "~/Library/Caches/Muskey",
    "~/Library/HTTPStorages/com.lowtechguys.Muskey",
    "~/Library/HTTPStorages/com.lowtechguys.Muskey.binarycookies",
    "~/Library/Logs/Muskey.log*",
    "~/Library/Preferences/com.lowtechguys.Muskey.plist",
    "~/Library/WebKit/com.lowtechguys.Muskey",
  ]
end
