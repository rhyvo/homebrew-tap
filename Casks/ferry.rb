cask "ferry" do
  version "1.5.6"

  on_arm do
    sha256 "c79cfa6a9f4028f4310f987039f88f65748cc018bde141eaf28338739ed6c357"

    url "https://github.com/rhyvo/Ferry/releases/download/v#{version}/Ferry-#{version}.dmg"
  end
  on_intel do
    sha256 "ca99dae0447fa4a37fb64d2a0846a6b0aedabd1ba573beaad906b6fdf0fc095a"

    url "https://github.com/rhyvo/Ferry/releases/download/v#{version}/Ferry-#{version}-Intel.dmg"
  end

  name "Ferry"
  desc "Play Windows games"
  homepage "https://rhyvo.github.io/Ferry/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
