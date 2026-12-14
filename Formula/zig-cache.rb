class ZigCache < Formula
  desc "Manage local Zig build caches under a shared disk budget"
  homepage "https://github.com/davidxifeng/zig-build-cache"
  url "https://github.com/davidxifeng/zig-build-cache/releases/download/v0.16.0/zig-cache-0.16.0-universal-macos.tar.gz"
  version "0.16.0"
  sha256 "b6b5b7eeb4a3796f2cb9b117f40fe4c6c9909f7ef30f737b031be08c038a324e"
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
