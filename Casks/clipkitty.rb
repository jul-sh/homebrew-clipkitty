cask "clipkitty" do
  version "1.13.1547"
  sha256 "d4cfee5153b9726b89147934f413d368ac8b645306e8cf4701e0092a01abbcfa"

  url "https://github.com/jul-sh/clipkitty/releases/download/v1.13.1547/ClipKitty.dmg"
  name "ClipKitty"
  desc "Clipboard history manager with instant fuzzy search"
  homepage "https://github.com/jul-sh/clipkitty"

  app "ClipKitty.app"

  postflight do
    system_command "/usr/sbin/chown",
                   args: ["-R", "#{ENV["USER"]}:staff", "#{appdir}/ClipKitty.app"],
                   sudo: true
  end
end
