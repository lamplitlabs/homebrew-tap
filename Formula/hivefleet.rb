# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.17. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hive-v0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "496512ab4f527f08155ddaef65cf5ba1160b74b29220a4cc860ddf0897078051"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hive-v0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "bad8e1177a411a4eec5ef3414d73a7c9a6f2c936173e8bd7cf828f890b68ecb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hive-v0.1.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "595353817538093bffbb178296e8e4489a01864b8991727343464cc7ea6432f9"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hive-v0.1.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f23acd6b5ff9fbca749a402e8d50b986eba94a228946b5fa5f765232e76afe6"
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
