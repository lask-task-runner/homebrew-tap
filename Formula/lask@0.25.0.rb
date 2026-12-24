class LaskAT0250 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.25.0/lask-v0.25.0-macos-arm64.tar.gz"
      sha256 "90cabbb356f348f3194c37a85e1326c1a57f9b61cce4d9af1a648f9d0fbc4f83"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.25.0/lask-v0.25.0-macos-amd64.tar.gz"
      sha256 "6bf23903bc64669193163c96ad1dfb424aff28670ac5f62d7f56369f13802356"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.25.0/lask-v0.25.0-linux-amd64.tar.gz"
      sha256 "538e6f9e8c3b23b483f12b2e8f87d2cd0750eaffc42245bfc904218d02467d2d"
    end
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.25.0/lask-v0.25.0-linux-arm64.tar.gz"
      sha256 "83a6febd7e3711b5fbaa9390b6b913ac28aea86cc50e5ac6d34464562ecb6c42"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
