# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.19. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hive-v0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "32862a0abb803e5292d7fb0ab48cd56c982245fd342a3de6c3fd6efc51d78361"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hive-v0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "b935f091e67facfb3a7d58761327b874fdb8a89f128cc7835600813dba1f1d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hive-v0.1.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62c7d898a28bfb4d175c5bc2424733c2fb1df906ba9e538b97f7b9519b04d726"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hive-v0.1.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e514bedae238591699b56aaa593554fb7a8e6de829862f13a53e2014435663c"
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
