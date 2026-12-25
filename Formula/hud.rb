class Hud < Formula
  desc "Heads-up display for your developer machine in the terminal"
  homepage "https://github.com/nimble-123/macos-hud"
  url "https://github.com/nimble-123/macos-hud/releases/download/v0.16.0/hud-0.16.0-aarch64-apple-darwin.tar.gz"
  sha256 "d137bf4bb926a5cddc64f822de33f1a092c826e5090ba132d1cf6e4634ff9195"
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
