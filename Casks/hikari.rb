cask "hikari" do
  version "1.3.0"
  sha256 "fc43e653a17c0dedad6bae7821ed07926f15125494bf3f5fef160eee560f68de"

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
