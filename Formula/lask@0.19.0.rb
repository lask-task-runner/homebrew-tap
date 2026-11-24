class LaskAT0190 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.19.0/lask-v0.19.0-macos-arm64.tar.gz"
      sha256 "4ae985be4fdda066e3c96c7f259f1c876e45c32aae9aaa34ecc904608d8ba1d2"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.19.0/lask-v0.19.0-macos-amd64.tar.gz"
      sha256 "c19f746877891fab26a8850dcd0090cc2abd4bdd307dd80e54303b030e7deed8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.19.0/lask-v0.19.0-linux-amd64.tar.gz"
      sha256 "95c2351b9a7cde76b324a25aefc519f74c30223b3567f4381f289ac306c30d7a"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
