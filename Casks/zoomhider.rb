cask "zoomhider" do
  version "1.2.0"
  sha256 "c4b96cdc7c7cb94f51b18730cefab61933ba37cb03e94f6fcc4fa0cac3e10be4"

  url "https://files.lowtechguys.com/releases/ZoomHider-#{version}.dmg"
  name "ZoomHider"
  desc "Hide Zoom floating controls when sharing the screen"
  homepage "https://lowtechguys.com/zoomhider/"

  livecheck do
    url "https://files.lowtechguys.com/zoomhider/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "ZoomHider.app"

  uninstall quit: "com.lowtechguys.ZoomHider"

  zap trash: [
    "~/Library/Application Scripts/com.lowtechguys.ZoomHider-LaunchAtLoginHelper",
    "~/Library/Application Support/ZoomHider",
    "~/Library/Containers/com.lowtechguys.ZoomHider-LaunchAtLoginHelper",
    "~/Library/Preferences/com.lowtechguys.ZoomHider.plist",
    "~/Library/WebKit/com.lowtechguys.ZoomHider",
  ]
end
