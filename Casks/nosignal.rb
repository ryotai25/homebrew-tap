cask "nosignal" do
  version "0.1.0"
  sha256 "18b415a21f6adda9dcd3dee887056d7dbb615aa2a9e1056ea94921de39380d59"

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
