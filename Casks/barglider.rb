cask "barglider" do
  version "1.0.1"
  sha256 "54c5e060cff4c3fb1063556ac01f9fd0cde00307fc99705862198472e713af18"

  url "https://files.lowtechguys.com/releases/Barglider-#{version}.dmg"
  name "Barglider"
  desc "Trackpad gestures for menu bar icons"
  homepage "https://lowtechguys.com/barglider/"

  livecheck do
    url "https://files.lowtechguys.com/barglider/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Barglider.app"

  uninstall quit: "com.lowtechguys.Barglider"

  zap trash: [
    "~/Library/Caches/com.lowtechguys.Barglider",
    "~/Library/HTTPStorages/com.lowtechguys.Barglider",
    "~/Library/HTTPStorages/com.lowtechguys.Barglider.binarycookies",
    "~/Library/Preferences/com.lowtechguys.Barglider.plist",
    "~/Library/WebKit/com.lowtechguys.Barglider",
  ]
end
