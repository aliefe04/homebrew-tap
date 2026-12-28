class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.0/colophon_0.1.0_darwin_amd64.tar.gz"
      sha256 "e8fefadb8e2d8fa3726f6313e85af141f809cb8aeaee41eaac5b1d3ba375da4e"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.0/colophon_0.1.0_darwin_arm64.tar.gz"
      sha256 "23b6c2cda42c23eea9fce2d5ddb27eea31df10d9f0cad6c444937a31960bf0df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.0/colophon_0.1.0_linux_amd64.tar.gz"
      sha256 "d87c7a510181fad898a8c9660ad1fdf8181c25f0433ceefc87275a1e39352d0a"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.0/colophon_0.1.0_linux_arm64.tar.gz"
      sha256 "b60af79d5ae45ac0877e47f2b695dac6541a5c6d83c44d3787f06a540dda9252"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
