class Mux < Formula
  desc "Copy and sync files between folders, the web, buckets and other machines"
  homepage "https://github.com/yuvichh/mux"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.5.0/mux-aarch64-darwin.tar.gz"
      sha256 "c81e2cfd258b79b8d6ca77ee17da82094feb5c52c8a383546284dd713aeae7c9"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.5.0/mux-x86_64-darwin.tar.gz"
      sha256 "eb47038fb472ed00b9211306294ba91a9144a276fd565319fa2593fa14aa2b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.5.0/mux-aarch64-linux.tar.gz"
      sha256 "aa661a99263658db25e6acdb2956df60b009e50ca994deb8cd95409de71741c6"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.5.0/mux-x86_64-linux.tar.gz"
      sha256 "d6771561b9254c6c1af3d05da436f95e3b70dfba95062725dc5bf5b6b9bfd088"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
