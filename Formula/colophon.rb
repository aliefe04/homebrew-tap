class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.3.0/colophon_0.3.0_darwin_amd64.tar.gz"
      sha256 "405f7b74eb0c6e9e9224ea39ea456167b5cebc823bbb2cfe9c41ff04e470b165"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.3.0/colophon_0.3.0_darwin_arm64.tar.gz"
      sha256 "d90ff5e6b34793ebec91e0391265f98750fbf9b4f41a1bc4a6e1e21f03df2954"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.3.0/colophon_0.3.0_linux_amd64.tar.gz"
      sha256 "1bf8c4bb3a0ca811b7222fa5ddc1b11367e01717afe91a24f5af05bc4f7ee50f"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.3.0/colophon_0.3.0_linux_arm64.tar.gz"
      sha256 "1372773123bc6d2e1ce3cfd84a5240325f1b86b67beeb7da57bd2c068b00f2cd"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
