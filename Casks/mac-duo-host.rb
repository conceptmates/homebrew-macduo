cask "mac-duo-host" do
  version "1.0.0"

  on_arm do
    sha256 "0b1fc34189c5a4d069018f488cfd7550c15f77464d9f8dbae71f32ac0a9a211b"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-Host-arm64.zip"
  end
  on_intel do
    sha256 "8d3154960e80f6ce9bfa8b116607743cc6a9ebe43d080c21111bfca7ed4bea7b"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-Host-universal.zip"
  end

  name "Mac Duo Host"
  desc "Share this computer's screen, keyboard and mouse with a viewer"
  homepage "https://github.com/conceptmates/mac-duo"

  depends_on macos: :sonoma

  app "Mac Duo Host.app"

  # Signed with Mac Duo's own certificate, not notarized by Apple, so clear the quarantine flag
  # or Gatekeeper refuses to open it. No install step can do this yet, so this stays a postflight.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Mac Duo Host.app"]
  end

  uninstall quit:       "dev.beam.host",
            login_item: "Mac Duo Host"

  zap trash: [
    "~/Library/Application Support/Beam",
    "~/Library/Logs/Beam",
    "~/Library/Preferences/dev.beam.host.plist",
  ]
end
