class ZigCache < Formula
  desc "Manage local Zig build caches under a shared disk budget"
  homepage "https://github.com/davidxifeng/zig-build-cache"
  url "https://github.com/davidxifeng/zig-build-cache/releases/download/v0.20.1/zig-cache-0.20.1-universal-macos.tar.gz"
  version "0.20.1"
  sha256 "12d7d6c69620d021023104f31482eab15f4ad6f5ac6ac683fa9dff0f031cd1e2"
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
