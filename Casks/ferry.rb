cask "ferry" do
  version "1.6.0"

  on_arm do
    sha256 "da802f137481bec8531e6b522d8bcd4c9df471890711f937ca6c830e6f34717e"

    url "https://github.com/rhyvo/Ferry/releases/download/v#{version}/Ferry-#{version}.dmg"
  end
  on_intel do
    sha256 "e4698da5570db1b3fb214412b318f90fde0e09cf70e3c97f9669b18b6e5df076"

    url "https://github.com/rhyvo/Ferry/releases/download/v#{version}/Ferry-#{version}-Intel.dmg"
  end

  name "Ferry"
  desc "Play Windows games"
  homepage "https://rhyvo.github.io/Ferry/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Ferry.app"

  zap trash: [
    "~/Library/Application Support/Ferry",
    "~/Library/Caches/app.ferry.Ferry",
    "~/Library/Preferences/app.ferry.Ferry.plist",
  ]

  caveats <<~EOS
    Ferry isn't notarized by Apple yet. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security, scroll down, and click Open Anyway next to Ferry.
    On an Intel Mac this installs the Intel beta.
  EOS
end
