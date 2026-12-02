class LaskAT0200 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.20.0/lask-v0.20.0-macos-arm64.tar.gz"
      sha256 "5d2704e876069a32ae666a666c0897d0cb4d45288df9c295650bc6a0aa324f3f"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.20.0/lask-v0.20.0-macos-amd64.tar.gz"
      sha256 "65024aae503007c5f293b10506102b939e3d0e9cf38c337b626cfaf3e4509a7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.20.0/lask-v0.20.0-linux-amd64.tar.gz"
      sha256 "5ee5ef0798ddd545a6ceef032491fea277b280b60a63b6284476a150c9402bb9"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
