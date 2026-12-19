cask "hikari" do
  version "3.5.0"
  sha256 "20500fe074400f63cf7f3891fee0d68161eb8707bfb91cf7aa3b51f4e6bda205"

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
