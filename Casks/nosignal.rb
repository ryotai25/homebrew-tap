cask "nosignal" do
  version "0.3.2"
  sha256 "0e25b9fdd15b973b2c878a8f4fa72438a6013daddf555edef7e65c75c02b2837"

  url "https://github.com/ryotai25/NoSignal/releases/download/v#{version}/NoSignal.zip"
  name "NoSignal"
  desc "Menu bar app that logically disconnects external displays"
  homepage "https://github.com/ryotai25/NoSignal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoSignal.app"

  uninstall quit: "dev.ryotai.nosignal"

  zap trash: "~/Library/Preferences/dev.ryotai.nosignal.plist"
end
