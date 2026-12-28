cask "pawstat" do
  version "0.1.2"
  sha256 "e8ea847f91d1507fb083c3e9e05799c2635f413aae68c1c614217f80080ffd85"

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
