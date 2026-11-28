cask "istherenet" do
  version "1.7.1"
  sha256 "dd2febaa9a8991e252153b4114921746947cb2c5b5a673ec4e285427837ceb4c"

  url "https://files.lowtechguys.com/releases/IsThereNet-#{version}.dmg"
  name "IsThereNet"
  desc "Internet connection status indicator"
  homepage "https://lowtechguys.com/istherenet/"

  livecheck do
    url "https://files.lowtechguys.com/istherenet/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on :macos

  app "IsThereNet.app"

  uninstall quit: "com.lowtechguys.IsThereNet"

  zap trash: [
        "~/.config/istherenet",
        "~/.logs/istherenet-shell-cmd.log",
        "~/.logs/istherenet.log",
        "~/Library/Caches/com.lowtechguys.IsThereNet",
        "~/Library/HTTPStorages/com.lowtechguys.IsThereNet",
        "~/Library/HTTPStorages/com.lowtechguys.IsThereNet.binarycookies",
        "~/Library/Preferences/com.lowtechguys.IsThereNet.plist",
        "~/Library/WebKit/com.lowtechguys.IsThereNet",
      ],
      rmdir: "~/.logs"
end
