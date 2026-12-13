class LaskAT0230 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.23.0/lask-v0.23.0-macos-arm64.tar.gz"
      sha256 "c2f61c05219f228e3aa7d04e6bc7be5f3181ea0240a1632258649cfcba2bfd76"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.23.0/lask-v0.23.0-macos-amd64.tar.gz"
      sha256 "ca6edfdc7e5e37afa5f099784e077438eb7acc9f9bb26d4e4399cd2486bf419f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.23.0/lask-v0.23.0-linux-amd64.tar.gz"
      sha256 "63ff60eb2e2fe4053cc17a92f64f0f02a8f38ed7468275a44ea5ce12c4013c37"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
