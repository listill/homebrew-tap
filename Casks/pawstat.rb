cask "pawstat" do
  version "0.1.0"
  sha256 "dd4a1ead33ebfb87c20b7323d79b5960dcd0c54e94c87abf7bcee00274969b6a"

  url "https://github.com/listill/PawStat/releases/download/v#{version}/PawStat-#{version}-arm64.dmg"
  name "PawStat"
  desc "Native macOS hardware monitor and 2.5D pixel desk pet"
  homepage "https://github.com/listill/PawStat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PawStat.app"

  caveats <<~EOS
    PawStat is ad-hoc signed without a paid Apple Developer ID certificate.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/PawStat.app
    Or install directly with:
      brew install --cask --no-quarantine listill/tap/pawstat
  EOS

  zap trash: [
    "~/Library/Application Support/PawStat",
    "~/Library/Caches/app.pawstat.mac",
    "~/Library/Preferences/app.pawstat.mac.plist",
  ]
end
