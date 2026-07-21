class Meow < Formula
  desc "Keyboard and mouse sharing over iroh for macOS"
  homepage "https://github.com/trchopan/meow"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trchopan/meow/releases/download/v0.2.0/meow-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2709bc94e667fbf53c7e38e514c42e008c606df4c354b788e2c46a2ead0f4e6d"
    else
      url "https://github.com/trchopan/meow/releases/download/v0.2.0/meow-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c41f03f194ccc86005642f94bc180fc6bbe59ec2775ba786f9d80a96177f6e3"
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
