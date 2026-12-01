cask "vortex" do
  version "1.0"
  sha256 "f42f424e341f9a8de7b49a8392655e57b105666ad7fe82fe93fb3cab7bdf6859"

  url "https://github.com/Rajkumar07793/MacCleaner/releases/download/v#{version}/VORTEX-beta.dmg"
  name "VORTEX"
  desc "Native Swift macOS storage cleaner, dev-cache purger, and smart file organizer"
  homepage "https://github.com/Rajkumar07793/MacCleaner"

  depends_on macos: ">= :sonoma"

  app "MacCleaner.app"

  zap trash: [
    "~/Library/Application Support/MacCleaner",
    "~/Library/Caches/com.rktech.MacCleaner",
    "~/Library/Preferences/com.rktech.MacCleaner.plist",
    "~/Library/Saved Application State/com.rktech.MacCleaner.savedState",
  ]
end
