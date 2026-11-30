class Ketodisk < Formula
  desc "Free up disk space on macOS APFS without deleting files"
  homepage "https://github.com/subwaycookiecrunch/ketodisk"
  license "MIT"

  on_arm do
    url "https://github.com/subwaycookiecrunch/ketodisk/releases/download/v0.1.2/ketodisk-v0.1.2-macos-arm64.tar.gz"
    sha256 "416a8960d87d98582691ede32287cbd733317837b01a1f5f9b79c5f28ae7c888"
  end

  on_intel do
    url "https://github.com/subwaycookiecrunch/ketodisk/releases/download/v0.1.2/ketodisk-v0.1.2-macos-x86_64.tar.gz"
    sha256 "66c56b4918e097013af783b1c02d3737281ba0e5f04d97c7d5ec5e3b366bcd70"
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
