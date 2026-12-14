cask "mac-duo-host" do
  version "1.0.0"

  on_arm do
    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-Host-arm64.zip"
    sha256 "0b1fc34189c5a4d069018f488cfd7550c15f77464d9f8dbae71f32ac0a9a211b"
  end
  on_intel do
    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-Host-universal.zip"
    sha256 "8d3154960e80f6ce9bfa8b116607743cc6a9ebe43d080c21111bfca7ed4bea7b"
  end

  name "Mac Duo Host"
  desc "Share this Mac's screen, keyboard and mouse with Mac Duo"
  homepage "https://github.com/conceptmates/mac-duo"

  depends_on macos: ">= :sonoma"

  app "Mac Duo Host.app"

  # Signed with Mac Duo's own certificate, not notarized by Apple.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Mac Duo Host.app"]
  end

  uninstall quit:       "dev.beam.host",
            login_item: "Mac Duo Host"

  zap trash: [
    "~/Library/Preferences/dev.beam.host.plist",
    "~/Library/Logs/Beam",
    "~/Library/Application Support/Beam",
  ]
end
