cask "hikari" do
  version "1.5.0"
  sha256 "fb09dc87f0d47b5f4d1dff44db43253e9b8dd3b50d56d140b18a70c0c77c13e4"

  url "https://github.com/Hikari-wallpapers/hikari-macos/releases/download/v#{version}/Hikari-#{version}.dmg"
  name "Hikari"
  desc "Native macOS live wallpaper engine with Metal shaders, auto-pause, and Sparkle updates"
  homepage "https://github.com/Hikari-wallpapers/hikari-macos"

  depends_on macos: ">= :sonoma"

  app "Hikari.app"

  zap trash: [
    "~/Library/Application Support/Hikari",
    "~/Library/Preferences/local.osman.hikari.plist",
  ]
end
