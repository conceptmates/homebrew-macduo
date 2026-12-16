cask "mac-duo-host" do
  version "1.1.0"

  on_arm do
    sha256 "141d8f5ba0633af18baf1e15429d5aa6fcea8e5ad818655e3ac539d8a0a2fd8c"

    url "https://github.com/conceptmates/mac-duo/releases/download/v#{version}/Mac-Duo-Host-arm64.zip"
  end
  on_intel do
    sha256 "3360619fbba4fec4f608c5e8aa91e989284d59333db9c4698bb450ff7cac64c6"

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
