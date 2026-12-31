class LaskAT0260 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.26.0/lask-v0.26.0-macos-arm64.tar.gz"
      sha256 "e4ccd17646b26a4870a4c4edcdf51114563fc2a7f16a56b4f52e1bf334424f81"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.26.0/lask-v0.26.0-macos-amd64.tar.gz"
      sha256 "f9c64f8ac5af6b6d8ceda04f10f1a163e7521374d6ef97fa8eea5846e0ed7689"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.26.0/lask-v0.26.0-linux-amd64.tar.gz"
      sha256 "32708c6a582ade192fd1af465d2f6f4a625fde59e65254c237e102a64283e7ed"
    end
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.26.0/lask-v0.26.0-linux-arm64.tar.gz"
      sha256 "01c99d60ae4dc969a2d99126e33181b43b9b06f63110839cc078e93b4af9db1f"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
