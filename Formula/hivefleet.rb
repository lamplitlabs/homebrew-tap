# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.37. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hive-v0.1.37-aarch64-apple-darwin.tar.gz"
      sha256 "907a2d68be2c534a00801ec4b2614ea24b9f52888880ddb4c7df2ed0b9788ab9"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hive-v0.1.37-x86_64-apple-darwin.tar.gz"
      sha256 "74c9efca0e2cfeda8a729ecfc592e88a0fca4b0ebc07abdc9c5fde9d302fb6eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hive-v0.1.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f5b50c85cc148101e552a96175dea74d83a8fad095bb0811a3a74daa597de86"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hive-v0.1.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "736dadd665025e82f48130463c3e558706a1891176d7c3062717ce4cac19f840"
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
