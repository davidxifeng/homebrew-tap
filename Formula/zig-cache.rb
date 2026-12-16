class ZigCache < Formula
  desc "Manage local Zig build caches under a shared disk budget"
  homepage "https://github.com/davidxifeng/zig-build-cache"
  url "https://github.com/davidxifeng/zig-build-cache/releases/download/v0.19.0/zig-cache-0.19.0-universal-macos.tar.gz"
  version "0.19.0"
  sha256 "fe90bdd8987663ede613fbee1ee7fc4da0a2cbc25c62668ff5f446589c8f38ff"
  license "MIT"

  depends_on macos: :sonoma
  depends_on "zig"

  def install
    bin.install "zig-cache", "zig-cache-shim"
  end

  test do
    ENV["ZCACHE_HOME"] = (testpath/"managed").to_s
    assert_equal "zig-cache #{version}", shell_output("#{bin}/zig-cache --version").strip
    assert_match "zig-cache-shim install", shell_output("#{bin}/zig-cache-shim --help")
    assert_match "Build route: managed.", shell_output("#{bin}/zig-cache doctor .")
    refute_predicate testpath/"managed", :exist?
  end
end
