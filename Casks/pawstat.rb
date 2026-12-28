cask "pawstat" do
  version "0.1.1"
  sha256 "efee73c776d54f2bd93657ad8348d656e275353a72517670f76da27e147ea4d3"

  url "https://github.com/listill/PawStat/releases/download/v#{version}/PawStat-#{version}-arm64.dmg"
  name "PawStat"
  desc "Native macOS hardware monitor and 2.5D pixel desk pet"
  homepage "https://github.com/listill/PawStat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "PawStat.app"

  caveats <<~EOS
    PawStat is ad-hoc signed without a paid Apple Developer ID certificate.
    Before launching for the first time, clear the Gatekeeper quarantine flag:
      xattr -cr /Applications/PawStat.app
  EOS

  zap trash: [
    "~/Library/Application Support/PawStat",
    "~/Library/Caches/app.pawstat.mac",
    "~/Library/Preferences/app.pawstat.mac.plist",
  ]
end
