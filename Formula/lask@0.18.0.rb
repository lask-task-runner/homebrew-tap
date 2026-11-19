class LaskAT0180 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.18.0/lask-v0.18.0-macos-arm64.tar.gz"
      sha256 "c37d28f69a872a03db8e4b53665c0dd566dd69eeceb71cb1d50133362952f31d"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.18.0/lask-v0.18.0-macos-amd64.tar.gz"
      sha256 "4363913cde7bcbd6543563e9c252c57d837dff4e0726de0fc153fc33ebd30832"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.18.0/lask-v0.18.0-linux-amd64.tar.gz"
      sha256 "84d73fa03057befc0e7f27b931ad9f27352029bd89102ae32918e340663cc4f9"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
