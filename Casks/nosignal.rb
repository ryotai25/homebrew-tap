cask "nosignal" do
  version "0.2.0"
  sha256 "b8362545f6719ee71b04355b4d3673e12a2e949ca982941162f421a2de82d10b"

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
