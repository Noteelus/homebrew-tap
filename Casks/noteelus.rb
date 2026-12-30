cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.344"
  sha256 arm:   "102592ce1872790db8bf7c63552c41061f7ff639326b0b4537376e1fee64050e",
         intel: "a29e8f2b5bccccc2f5cfc45572818a5f4669cd6bf54288e97d28fad404859a7c"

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
