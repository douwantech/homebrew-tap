cask "boltclip" do
  version "1.0.0"
  sha256 "e98dfd95b37fcc4e26390431a7ef2ce75d650fb41bb6f8a933f14f238f1c5e1b"

  url "https://github.com/douwantech/boltclip/releases/download/v#{version}/BoltClip-#{version}.dmg"
  name "BoltClip"
  desc "Fast offline macOS menu bar clipboard history manager with image OCR"
  homepage "https://github.com/douwantech/boltclip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "BoltClip.app"

  uninstall quit: "com.boltclip.app"

  zap trash: [
    "~/Library/Application Support/com.boltclip.app",
    "~/Library/Preferences/com.boltclip.app.plist",
  ]
end
