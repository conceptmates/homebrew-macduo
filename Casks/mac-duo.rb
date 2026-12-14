cask "mac-duo" do
  version "1.0.0"

  on_arm do
    sha256 "bd203aa5e19e9d875e3b3a2b2ab405fb82337e7fdc125fd194bd404bf4148905"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-arm64.zip"
  end
  on_intel do
    sha256 "1cac0d7bf245407d5e60c1ac0c3d5940ca7d5ef6f2b9ced3574c70504935a085"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-universal.zip"
  end

  name "Mac Duo"
  desc "Screen, keyboard and mouse sharing over a direct Wi-Fi link"
  homepage "https://github.com/conceptmates/mac-duo"

  depends_on macos: :sonoma

  app "Mac Duo.app"

  # Signed with Mac Duo's own certificate, not notarized by Apple, so clear the quarantine flag
  # or Gatekeeper refuses to open it. No install step can do this yet, so this stays a postflight.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Mac Duo.app"]
  end

  uninstall quit:       "dev.beam.view",
            login_item: "Mac Duo"

  zap trash: [
    "~/Library/Logs/Beam",
    "~/Library/Preferences/dev.beam.view.plist",
  ]
end
