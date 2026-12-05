cask "boltdisplay" do
  version "1.0.1,20261205132015"
  sha256 "f0a3623caf2716af3f43106e4027352e660da82de6d8656e70b167d911df1474"

  url "https://boltdisplay.com/download/BoltDisplay-#{version.csv.first}-#{version.csv.second}.dmg"
  name "BoltDisplay"
  desc "Use an old 5K iMac or Mac as a 5K 60Hz external monitor over Thunderbolt"
  homepage "https://boltdisplay.com/"

  livecheck do
    url "https://boltdisplay.com/version.json"
    strategy :json do |json|
      next if json["version"].blank? || json["build"].blank?

      "#{json["version"]},#{json["build"]}"
    end
  end

  depends_on macos: :big_sur

  app "BoltDisplay.app"
  app "BoltDisplay Receiver.app"

  uninstall quit: [
    "com.boltdisplay.sender",
    "com.boltdisplay.receiver",
  ]

  zap trash: [
    "~/Library/Application Support/BoltDisplay",
    "~/Library/Application Support/TargetBridge",
    "~/Library/Application Support/TargetBridge Receiver",
    "~/Library/Preferences/com.boltdisplay.receiver.plist",
    "~/Library/Preferences/com.boltdisplay.sender.plist",
  ]

  caveats <<~EOS
    BoltDisplay.app (Sender) requires macOS 14.0 (Sonoma) or later.
    BoltDisplay Receiver.app supports macOS 11.0 (Big Sur) or later.
    If you installed the optional virtual audio driver (/Library/Audio/Plug-Ins/HAL/BoltDisplayAudio.driver),
    remove it from within BoltDisplay before uninstalling.
  EOS
end
