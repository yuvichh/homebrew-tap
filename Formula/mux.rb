class Mux < Formula
  desc "Copy and sync files between folders, the web and other machines"
  homepage "https://github.com/yuvichh/mux"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.3.0/mux-aarch64-darwin.tar.gz"
      sha256 "426f32d2388492925c99f282bdee50b471e5e7eaf93c860a96ee3c7fdda2cf12"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.3.0/mux-x86_64-darwin.tar.gz"
      sha256 "8ca7f1c8258a0785f816771d675316d6e215f3800a8c5d9428406cbcb5bcd8a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuvichh/mux/releases/download/v0.3.0/mux-aarch64-linux.tar.gz"
      sha256 "7bd246db8cfa0d5ed515821b9bfa7fa7f90de5ad175668a1ecb7cd679d8deed1"
    end
    on_intel do
      url "https://github.com/yuvichh/mux/releases/download/v0.3.0/mux-x86_64-linux.tar.gz"
      sha256 "2600a98616b708f7c7924c2af6955f0be23964d200829a988af3309b5817f47e"
    end
  end

  def install
    bin.install "mux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mux --version")
  end
end
