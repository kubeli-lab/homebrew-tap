cask "tunnelbar" do
  version "0.2.0"
  sha256 "4f18938c57164d3064b931cf2498ee632c4318fd212c3fdcc28c88620adb22b2"

  url "https://github.com/kubeli-lab/tunnelbar/releases/download/v#{version}/TunnelBar-#{version}.zip"
  name "TunnelBar"
  desc "Cloudflare Tunnels in the macOS menu bar"
  homepage "https://kubeli-lab.github.io/tunnelbar/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "TunnelBar.app"

  uninstall quit: "fr.kubeli-lab.tunnelbar"

  zap trash: [
    "~/Library/Application Support/Tunnelbar",
    "~/.config/tunnelbar",
  ]

  caveats <<~EOS
    TunnelBar is signed ad hoc and not notarized by Apple. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine /Applications/TunnelBar.app
  EOS
end
