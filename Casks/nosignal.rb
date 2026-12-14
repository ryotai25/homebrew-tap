cask "nosignal" do
  version "0.3.0"
  sha256 "ad2d070a78a1fd33296b2c400b1edb758e62722ff7a5f149c41bd3b0ed78179d"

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
