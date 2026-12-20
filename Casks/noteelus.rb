cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.255"
  sha256 arm:   "1970955f3ab9a593e43d5bad3d8acae199289393fe7ecc69662832d4655e102d",
         intel: "4a0a55b44636d2eec11b29aca0f2b330efca74679a5160903799b2cbf75062b0"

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
