class Meow < Formula
  desc "macOS-first keyboard and mouse sharing over iroh"
  homepage "https://github.com/trchopan/meow"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trchopan/meow/releases/download/v0.1.0/meow-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fc5219cf8ee38e715288120231061c563f9909aa327b9d859a0f68230a7aa290"
    else
      url "https://github.com/trchopan/meow/releases/download/v0.1.0/meow-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "8261dc9d99399692e04c3080e60c7930d0e831495f3e454404744c124b3f6e39"
    end
  end

  def install
    bin.install "meow"
    prefix.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meow --version")
  end
end
