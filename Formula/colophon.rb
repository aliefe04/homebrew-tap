class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.4.0/colophon_0.4.0_darwin_amd64.tar.gz"
      sha256 "06aa0cd998ec0b87d2830a36556e89d8a669f2a12e63057fcc5efa381c838e8f"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.4.0/colophon_0.4.0_darwin_arm64.tar.gz"
      sha256 "695724fd2b7240d32e6c44a1b911abc56f7abf0349c8713dccab990c88b3e709"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.4.0/colophon_0.4.0_linux_amd64.tar.gz"
      sha256 "882502d260905dc9820e806d42e3e92bc1592dfbece3ac10e0ba12cf4a8ed47e"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.4.0/colophon_0.4.0_linux_arm64.tar.gz"
      sha256 "66294feebf6d2ff51bb44259c656517d5ead5884ae058338e70daa659f229a29"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
