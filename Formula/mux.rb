class Mux < Formula
  desc "Copy and sync files between folders, the web and other machines"
  homepage "https://github.com/yuvichh/mux"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.4.0/mux-aarch64-darwin.tar.gz"
      sha256 "20ef97001a5d77583a2a87ff48833dbbbc03e130fa419e17dc156d50a762f7cb"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.4.0/mux-x86_64-darwin.tar.gz"
      sha256 "fe8e08bfbfdc8e6b49397901427a146d17dc3d0543032b9c122869174705c1ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.4.0/mux-aarch64-linux.tar.gz"
      sha256 "2f2968be12df16c1d8212d041b91e80220804379118e48ff6d24011ad5f36c4d"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.4.0/mux-x86_64-linux.tar.gz"
      sha256 "53d992a71a6c48140818d0daeffce7f34de0d121907ffbb5d1ab31e369cefc61"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
