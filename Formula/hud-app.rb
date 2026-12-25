class HudApp < Formula
  desc "Heads-up display for your developer machine as a macOS app"
  homepage "https://github.com/nimble-123/macos-hud"
  url "https://github.com/nimble-123/macos-hud/releases/download/v0.16.0/hud-app-0.16.0-aarch64-apple-darwin.tar.gz"
  sha256 "294af080b28ae37d815592d8a1fbb84875d0c64c541476ecce0ea4de5eb4dbb4"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    prefix.install "hud.app"
    (bin/"hud-app").write <<~SH
      #!/bin/bash
      link="/Applications/hud.app"
      if [ ! -e "$link" ] && [ ! -L "$link" ]; then
        ln -s "#{opt_prefix}/hud.app" "$link" 2>/dev/null &&
          echo "Added hud to your Applications folder"
      fi
      exec /usr/bin/open "#{opt_prefix}/hud.app"
    SH
  end

  def caveats
    <<~TEXT
      Open the app with:
        hud-app
      The first start also adds it to your Applications folder.
      After uninstalling, remove that link with:
        rm /Applications/hud.app
    TEXT
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"hud.app"
    assert_match version.to_s, (prefix/"hud.app/Contents/Info.plist").read
  end
end
