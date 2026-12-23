class HudApp < Formula
  desc "Heads-up display for your developer machine as a macOS app"
  homepage "https://github.com/nimble-123/macos-hud"
  url "https://github.com/nimble-123/macos-hud/releases/download/v0.15.0/hud-app-0.15.0-aarch64-apple-darwin.tar.gz"
  sha256 "01cfd519dc4af43072cc1812c29cdfccea5d627d5e432c41d4803fec09f8f534"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    prefix.install "hud.app"
    (bin/"hud-app").write <<~SH
      #!/bin/bash
      exec /usr/bin/open "#{opt_prefix}/hud.app"
    SH
  end

  def caveats
    <<~TEXT
      Open the app with:
        hud-app
      To show it in your Applications folder:
        ln -sfn "#{opt_prefix}/hud.app" /Applications/hud.app
    TEXT
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"hud.app"
    assert_match version.to_s, (prefix/"hud.app/Contents/Info.plist").read
  end
end
