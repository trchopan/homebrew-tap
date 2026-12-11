class Meow < Formula
  desc "Keyboard and mouse sharing over iroh for macOS"
  homepage "https://github.com/trchopan/meow"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/trchopan/meow/releases/download/v0.2.0/meow-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "911b31ed82b70f8064ff7d451c6e7bf22814cd9bc1b220c0133b42e16f48ce57"
    else
      url "https://github.com/trchopan/meow/releases/download/v0.2.0/meow-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a666e5ffe5786d7feee42e4b3ae2646ef6dce8448ffc5081ffae82875bf0078"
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
