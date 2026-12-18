# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.31. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hive-v0.1.31-aarch64-apple-darwin.tar.gz"
      sha256 "0ca04521b7cf500cb7cd4209f585018442e5ab4a1a57a1edf7217a4ab65a18bc"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hive-v0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "9e687d0a244ffaa994d23cc65d35f9dfc19e7953d18c69cc2e7aea1d4ffa070d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hive-v0.1.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3111dec6f07352c8264424fd438677ae3bf843b8d992db1122d2ae6ad14ceced"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hive-v0.1.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d137b129d21ed8a1157b61a203b76ed4b06ab0df531478af40353e9693be3ea"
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
