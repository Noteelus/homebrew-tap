cask "noteelus" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.363"
  sha256 arm:   "a4f5ba0922dec69a10562ac36cc23ab8a1cda00c1ad0d965603fc46107562fda",
         intel: "91b898dc6de5c14ee4067510fc9af80c063d78398cac756248678b150d868aea"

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
