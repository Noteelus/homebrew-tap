cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.250"
  sha256 arm:   "5eea13232d0dfa6be3b328c01525760eaa10e1a2854db154e57b91d624ed5f30",
         intel: "dcf7e77e42064ca49901b4115e345f6501117790cf648569c404f8bb920315de"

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
