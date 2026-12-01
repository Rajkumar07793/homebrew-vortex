cask "vortex" do
  version "1.0"
  sha256 "d93d8905c911dfc9d19137a88e967f6317da3e5a9274a36e21f1828eb070a090"

  url "https://github.com/Rajkumar07793/MacCleaner/releases/download/v#{version}/VORTEX-beta.dmg"
  name "VORTEX"
  desc "Native Swift macOS storage cleaner, dev-cache purger, and smart file organizer"
  homepage "https://github.com/Rajkumar07793/MacCleaner"

  depends_on macos: ">= :sonoma"

  app "VORTEX.app"

  zap trash: [
    "~/Library/Application Support/MacCleaner",
    "~/Library/Caches/com.rktech.MacCleaner",
    "~/Library/Preferences/com.rktech.MacCleaner.plist",
    "~/Library/Saved Application State/com.rktech.MacCleaner.savedState",
  ]
end
