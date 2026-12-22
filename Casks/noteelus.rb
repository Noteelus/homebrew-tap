cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.271"
  sha256 arm:   "646596c6cdc244737b2df7d070c5e1d31be2ab7c12163e890d3d778fb6b6a982",
         intel: "4d5362f19f4e2642cc4f4cccac9e0626e5d6d9337c7709bbabefb85ba4c5686e"

  url "https://github.com/Noteelus/noteelus.github.io/releases/download/v#{version}/Noteelus-#{version}-mac-#{arch}.pkg",
      verified: "github.com/Noteelus/noteelus.github.io/"
  name "Noteelus"
  desc "Offline-first Markdown notes app with live math, charts, 2D/3D maps, and encrypted vaults"
  homepage "https://noteelus.github.io/"

  livecheck do
    url "https://noteelus.github.io/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  pkg "Noteelus-#{version}-mac-#{arch}.pkg"

  uninstall pkgutil: "com.melanoxy.noteelus",
            delete:  "/Applications/Noteelus.app"

  zap trash: [
    "~/Library/Application Support/Noteelus",
    "~/Library/LaunchAgents/com.melanoxy.noteelus.autostart.plist",
    "~/Library/Preferences/com.melanoxy.noteelus.plist",
  ]
end
