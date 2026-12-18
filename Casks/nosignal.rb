cask "nosignal" do
  version "0.4.1"
  sha256 "feb3c707d19a9d6b6f06e605bc8d3b9d8d64079cbe235fd6e29fec1a6c104985"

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
