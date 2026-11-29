cask "tokenpilot" do
  version "1.0.0"
  sha256 "bca135d8e9c769d763a85ba8f54e7a5f39c4cdd03b201ddb6385d304d9cb5680"

  url "https://github.com/eowlsdh/TokenPilot/releases/download/v#{version}/TokenPilot.zip"
  name "TokenPilot"
  desc "Zero-cookie, pure-Swift macOS menu bar and CLI monitor for AI coding agents"
  homepage "https://github.com/eowlsdh/TokenPilot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "TokenPilot.app"
  binary "#{appdir}/TokenPilot.app/Contents/MacOS/TokenMonitor", target: "tokenpilot"

  zap trash: [
    "~/Library/Application Support/TokenPilot",
    "~/Library/Preferences/com.tokenpilot.macos.plist",
    "~/Library/Saved Application State/com.tokenpilot.macos.savedState",
  ]

  caveats <<~EOS
    If macOS Gatekeeper warns on an ad-hoc signed build, right-click TokenPilot.app and choose Open,
    or remove the quarantine attribute only if you verified the SHA-256 checksum:
      xattr -dr com.apple.quarantine "#{appdir}/TokenPilot.app"

    If `tokenpilot` hangs or opens the app instead of printing output, the bundle is still
    quarantined; run the xattr command above after verifying the checksum.

    The bundled CLI is available as `tokenpilot` (for example: `tokenpilot summary`, `tokenpilot statusline`).
  EOS
end
