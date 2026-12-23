class Hud < Formula
  desc "Heads-up display for your developer machine in the terminal"
  homepage "https://github.com/nimble-123/macos-hud"
  url "https://github.com/nimble-123/macos-hud/releases/download/v0.15.0/hud-0.15.0-aarch64-apple-darwin.tar.gz"
  sha256 "e627a831fb109362d62b70be2fad90e4749c19c4363da60f70bddb440e5dc043"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hud"
  end

  test do
    assert_match "hud #{version}", shell_output("#{bin}/hud --version")
  end
end
