cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.253"
  sha256 arm:   "e8d7921c0109f93c2a89823e760c12f6c069c3fbfd38678cdcecf8a153cb76f1",
         intel: "965e0a93c94a5eb806069f42fb99980278b7a9fb94e534576542927dade57303"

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
