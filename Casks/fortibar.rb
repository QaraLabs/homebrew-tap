cask "fortibar" do
  version "2.0.0"
  sha256 "63a7a52b729f0a74f3d638413e3ab9801a054d625939801c3296fdd318ae30a2"

  url "https://github.com/QaraLabs/FortiBar/releases/download/v#{version}/FortiBar_v#{version}.dmg"
  name "FortiBar"
  desc "Menu bar client for FortiGate SSL VPN, built on openfortivpn"
  homepage "https://qaralabs.github.io/FortiBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "openfortivpn"
  depends_on macos: :sequoia

  app "FortiBar.app"
  binary "#{appdir}/FortiBar.app/Contents/MacOS/FortiBar", target: "fortibar"

  # Upgrades run the old version's uninstall: keep the sudo rule and helper here, only --zap removes them
  uninstall quit: "com.romanvassilchenko.FortiBar"

  zap delete: [
        "/etc/sudoers.d/fortibar",
        "/Library/PrivilegedHelperTools/com.romanvassilchenko.FortiBar",
      ],
      trash:  [
        "~/Library/Application Support/FortiBar",
        "~/Library/Logs/FortiBar",
      ]
end
