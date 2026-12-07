class LaskAT0210 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.21.0/lask-v0.21.0-macos-arm64.tar.gz"
      sha256 "1d3284569d3997c62e8b3d6bf89514028eb17e4001d11f8da1f32ec8cbe7316c"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.21.0/lask-v0.21.0-macos-amd64.tar.gz"
      sha256 "26ccd700d62663fc165c4c19735d6ce02361a0b558a9e243b2e4bcece69061ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.21.0/lask-v0.21.0-linux-amd64.tar.gz"
      sha256 "2220cf98c7e0a756c3e6e28b8c603af554d63f28af060c6a5946cd1b95687908"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
