class LaskAT0240 < Formula
  desc "Task runner with a typed language and pinned container environments"
  homepage "https://github.com/lask-task-runner/lask"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.24.0/lask-v0.24.0-macos-arm64.tar.gz"
      sha256 "672bbf98990ab6c24334390b1d8a608270a9b0627a62c800b908793acfdf1d63"
    end
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.24.0/lask-v0.24.0-macos-amd64.tar.gz"
      sha256 "a75dba07591ca4928d25ad67497e24fc0c0fd29bed11a55247644b3b14583675"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lask-task-runner/lask/releases/download/v0.24.0/lask-v0.24.0-linux-amd64.tar.gz"
      sha256 "2a9e889ef9199ac261eba7addf6288927ebc9d3fd00fe718bf88616cd6247cdb"
    end
  end

  def install
    bin.install "lask"
  end

  test do
    system "#{bin}/lask", "--help"
  end
end
