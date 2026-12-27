# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.40. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hive-v0.1.40-aarch64-apple-darwin.tar.gz"
      sha256 "66fe2bffb75a3f7524145467071da81416a8e2bd3369162d00d6c17045f628e3"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hive-v0.1.40-x86_64-apple-darwin.tar.gz"
      sha256 "4fb0eec17b5241ca482b632c32417d30218550defd341b7ed606a42a8f8446e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hive-v0.1.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "127899e6d81928446951e07d7f3abe8ea595265935ca5115ecda3d059dcd266c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hive-v0.1.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1adb63e61f6b46b16a748c321b36b88fe4318be9259bbe9a5ba1ce10530422f"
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
