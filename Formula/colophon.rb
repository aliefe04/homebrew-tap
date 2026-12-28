class Colophon < Formula
  desc "Terminal ebook reader with a memory"
  homepage "https://github.com/aliefe04/colophon"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.1/colophon_0.1.1_darwin_amd64.tar.gz"
      sha256 "2f84e7771dd1b3d9a81d4f032bf053f940828c3b21eada0239335b451654869e"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.1/colophon_0.1.1_darwin_arm64.tar.gz"
      sha256 "db62a17b42f66866c5752baa19b3b4c2a9bcfca41f64fa449c52db18c5153ffe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.1/colophon_0.1.1_linux_amd64.tar.gz"
      sha256 "f502aa7d2acbde105ddeea5a7185ee3093aa99f592fe9cbd91edaeff7575eabd"
    end

    on_arm do
      url "https://github.com/aliefe04/colophon/releases/download/v0.1.1/colophon_0.1.1_linux_arm64.tar.gz"
      sha256 "e9e6341219b05cda360d15d1fb01ea89a6cea32ca78d48016147d1ac57b68f18"
    end
  end

  def install
    bin.install "colophon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colophon --version")
  end
end
