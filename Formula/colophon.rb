class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.5.0/colophon_0.5.0_darwin_amd64.tar.gz"
      sha256 "6155f8f21a4c56ca67dfcd8af384af15bc57f387b9585ca4b41ae617e066814e"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.5.0/colophon_0.5.0_darwin_arm64.tar.gz"
      sha256 "9af667275a85af6b73efe53d6065a8e5ce5c428e8cb041329a714b94e364fc6f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.5.0/colophon_0.5.0_linux_amd64.tar.gz"
      sha256 "9b4ed22a96aa41cc541b9504a311430e7ddd433fe879223208ac8900999d17bd"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.5.0/colophon_0.5.0_linux_arm64.tar.gz"
      sha256 "726bc7bd663115fe13a09480a3ae7acf78f13a467983d5f563c92f52f774eb53"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
