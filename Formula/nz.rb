class Nz < Formula
  desc "Build and run native macOS apps from TSX with Zig extensions"
  homepage "https://github.com/davidxifeng/mini-nsh-zig"
  url "https://github.com/davidxifeng/mini-nsh-zig/releases/download/v0.1.0/nz-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "c61137beb941f6f746cba92b40458e08a81ec8ab35a94d62fa761316b70885f5"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "nz"
    doc.install "THIRD-PARTY-NOTICES.txt", "Rust-library.html"
  end

  test do
    assert_equal "nz #{version}", shell_output("#{bin}/nz --version").strip
    system bin/"nz", "init", "Demo"
    system bin/"nz", "run", "Demo", "--headless", "--press", "Tap", "--expect-text", "1"
  end
end
