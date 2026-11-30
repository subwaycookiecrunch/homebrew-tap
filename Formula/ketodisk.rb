class Ketodisk < Formula
  desc "Reclaim space on macOS APFS with lossless compression and file cloning"
  homepage "https://github.com/subwaycookiecrunch/ketodisk"
  license "MIT"

  on_arm do
    url "https://github.com/subwaycookiecrunch/ketodisk/releases/download/v0.1.1/ketodisk-v0.1.1-macos-arm64.tar.gz"
    sha256 "a3930004f15c768e68884aa8e477dd1707727b09ad86d3418821dee3a0a80e55"
  end

  on_intel do
    url "https://github.com/subwaycookiecrunch/ketodisk/releases/download/v0.1.1/ketodisk-v0.1.1-macos-x86_64.tar.gz"
    sha256 "03cd9b8fa6810de419cbe920c1740724f16161d20a0bce13a8497cde9d67f96a"
  end

  depends_on :macos

  def install
    bin.install "ketodisk"
    doc.install "README.md", "SECURITY.md", "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_equal "ketodisk #{version}", shell_output("#{bin}/ketodisk --version").strip
  end
end
