# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.23. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hive-v0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "365dbeedbd8b4c875694aa13475c585a84f981b6e2d3585bf6a593e98c3e376d"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hive-v0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "fa615f7c2b67b641c6020f1cc7f43a02be44239c19885ab5bc3c59bddf7760d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hive-v0.1.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cc3730fd1eee4adf88c89d77d1ebf009410234849c5c3628255779ceac03650"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hive-v0.1.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e691c6543c78856674125835d685baaa9a261aacef2c514e64edecb9e82277c2"
    end
  end

  conflicts_with "hive", because: "both install a `hive` program"

  def install
    # The program goes in libexec with a marker beside it, and bin gets a
    # link. The marker tells the program that Homebrew owns the file, and
    # gives the path that names it from one version to the next.
    libexec.install "hive"
    (libexec/"hive.managed").write <<~EOS
      by=Homebrew
      upgrade=brew upgrade hivefleet
      path=#{opt_bin}/hive
    EOS
    bin.install_symlink libexec/"hive"
  end

  def caveats
    <<~EOS
      Start the console:
        hive hub

      Upgrade with `brew upgrade hivefleet`. `hive update` does not replace
      a hive that Homebrew installed.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/hive version")
    assert_path_exists libexec/"hive.managed"
  end
end
