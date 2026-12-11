class LaskAT0220 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.22.0/lask-v0.22.0-macos-arm64.tar.gz"
      sha256 "35ab4c792e33e18ac4b14760c6bc8a402313aa1e40257711b74057f120bd253d"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.22.0/lask-v0.22.0-macos-amd64.tar.gz"
      sha256 "b85ab0367786a2950a7522990663008001edf9957ce3175a55231a2dcf69c33f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.22.0/lask-v0.22.0-linux-amd64.tar.gz"
      sha256 "1ec04112a49e511d11289a99c91d280dc1a2a76d595589ee60c8925858555b43"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
