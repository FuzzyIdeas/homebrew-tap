cask "istherenet" do
  version "1.7.4"
  sha256 "a1b4fd21e1ab3c4a67f678c2b245568cf6d5b0f14a68f436c5fce59e3bb0034a"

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
  depends_on macos: :monterey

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
