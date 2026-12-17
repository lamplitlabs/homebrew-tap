# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.30. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hive-v0.1.30-aarch64-apple-darwin.tar.gz"
      sha256 "6ca471f7e724b8323427545352af9b39b19f39f06afd4bb441329c3d380cd6c1"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hive-v0.1.30-x86_64-apple-darwin.tar.gz"
      sha256 "e90dace19dcb42ef98c45d0183b7d055e2b1cd2c56b692262f33206b78a0ea76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hive-v0.1.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4d938ccc8a4af016303f66a813f91caeb6f2342b3e9cb5ebef0a91221d62519"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hive-v0.1.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "edd8e7dbe82aaf72f22f83c80680d94a4edbd76c0a78d8aae4ed923615d918ec"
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
