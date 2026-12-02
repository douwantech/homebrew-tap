cask "boltclip" do
  version "1.0.2"
  sha256 "31ed7ade007aed0d03896399e3da526c175c640a31742e6063d363d99cec5c76"

  url "https://github.com/douwantech/boltclip/releases/download/v#{version}/BoltClip-#{version}.dmg"
  name "BoltClip"
  desc "Fast offline macOS menu bar clipboard history manager with image OCR"
  homepage "https://github.com/douwantech/boltclip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "BoltClip.app"

  uninstall quit: "com.boltclip.app"

  zap trash: [
    "~/Library/Application Support/com.boltclip.app",
    "~/Library/Preferences/com.boltclip.app.plist",
  ]
end
