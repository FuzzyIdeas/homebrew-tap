cask "istherenet" do
  version "1.7.3"
  sha256 "2ea37b232fa894cc6ef7542ccb580b308160f15bb150e757ad65d637412c3267"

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
