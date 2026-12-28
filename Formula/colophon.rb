class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.2.0/colophon_0.2.0_darwin_amd64.tar.gz"
      sha256 "2c097e588dbd1afe97de7c4b16ace0a699d2d0ba282defe1dc5a5ca398127d59"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.2.0/colophon_0.2.0_darwin_arm64.tar.gz"
      sha256 "f2ad4e3c76b5fa73a0c90c5604f28fbcc780ed6e856ca22949eb8ff167fce8e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.2.0/colophon_0.2.0_linux_amd64.tar.gz"
      sha256 "572ac32bb4e6dbf898fb6f3a8bc645b08db552dd791742f1ddae62a0a5feaaf9"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.2.0/colophon_0.2.0_linux_arm64.tar.gz"
      sha256 "8d71375b6d9f43741a4a6980c27d51c5d8260daad2b276b1fe73762cf3063a2f"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
