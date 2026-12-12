class ZigCache < Formula
  desc "Manage local Zig build caches under a shared disk budget"
  homepage "https://github.com/davidxifeng/zig-build-cache"
  url "https://github.com/davidxifeng/zig-build-cache/releases/download/v0.13.0/zig-cache-0.13.0-universal-macos.tar.gz"
  version "0.13.0"
  sha256 "0af03168f048a986e34010b91736948eb86aca84bf71a3002ffb29b2de62bab6"
  license "MIT"

  depends_on macos: :sonoma
  depends_on "zig"

  def install
    bin.install "zig-cache"
  end

  test do
    ENV["ZCACHE_HOME"] = (testpath/"managed").to_s
    assert_equal "zig-cache #{version}", shell_output("#{bin}/zig-cache --version").strip
    assert_match "Build route: managed.", shell_output("#{bin}/zig-cache doctor .")
    refute_predicate testpath/"managed", :exist?
  end
end
