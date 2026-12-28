cask "boltdisplay@2" do
  version "2.0.0,20261228090900"
  sha256 "c036e281b11a4634cd009a1de825bbf0b0ba483a1b4ac3a04923c02643036ee7"

  url "https://boltdisplay.com/download/BoltDisplay-2.0.0-20261228090900.dmg"
  name "BoltDisplay"
  desc "Use an old 5K iMac or Mac as a 5K 60Hz external monitor over Thunderbolt"
  homepage "https://boltdisplay.com/v2/"

  livecheck do
    url "https://boltdisplay.com/v2/version.json"
    strategy :json do |json|
      next if json["version"].blank? || json["build"].blank?

      "#{json["version"]},#{json["build"]}"
    end
  end

  conflicts_with cask: "boltdisplay"
  depends_on macos: :big_sur

  app "BoltDisplay.app"

  uninstall quit: [
    "com.boltdisplay.app",
    "com.boltdisplay.sender",
    "com.boltdisplay.receiver",
  ]

  zap trash: [
    "~/Library/Application Support/BoltDisplay",
    "~/Library/Application Support/BoltDisplay Receiver",
    "~/Library/Preferences/com.boltdisplay.app.plist",
    "~/Library/Preferences/com.boltdisplay.receiver.plist",
    "~/Library/Preferences/com.boltdisplay.sender.plist",
  ]

  caveats <<~EOS
    Sharing this Mac's screen requires macOS 13.0 (Ventura) or later. Making it a display requires macOS 11.0 (Big Sur) or later.
    If you installed the optional virtual audio driver (/Library/Audio/Plug-Ins/HAL/BoltDisplayAudio.driver),
    remove it from within BoltDisplay before uninstalling.
  EOS
end
