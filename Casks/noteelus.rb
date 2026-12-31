cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.347"
  sha256 arm:   "17042a4bee4ce548fa170bea6de3c9ee46c610c9a1a09a5c0b51d96a370623c1",
         intel: "aaf3ff99a817ccc6e452cce2340dfa0255fb1a6836fa299089ee112f1eeb667d"

  url "https://github.com/Noteelus/noteelus.github.io/releases/download/v#{version}/Noteelus-#{version}-mac-#{arch}.pkg",
      verified: "github.com/Noteelus/noteelus.github.io/"
  name "Noteelus"
  desc "Free offline notebook with live budgets, charts, 2D/3D maps, comic reader, and locked vaults"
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
