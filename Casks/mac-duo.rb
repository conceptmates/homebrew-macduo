cask "mac-duo" do
  version "1.1.0"

  on_arm do
    sha256 "043798917c54e5ec623c236dce46e78fb77e8286441ae7ba3d1be075c821fb63"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-arm64.zip"
  end
  on_intel do
    sha256 "3ee87b569d109edc46b8e22c9ec546a4e2cd656f90c601c1f2d836e238935107"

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
