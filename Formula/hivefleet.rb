# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.32. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hive-v0.1.32-aarch64-apple-darwin.tar.gz"
      sha256 "71df07cb4f8d4274b05ba9480b516bfc4da7559fdc693331036f69b74159a2e9"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hive-v0.1.32-x86_64-apple-darwin.tar.gz"
      sha256 "b7d7227bc6b58afb4a4044c0fd8f7f9cd2a16ff9974552b71530da314f20698f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hive-v0.1.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3c63ae782d780cd17bb1caad1330e51645ca5959d4d3db4d7905890368346ed"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hive-v0.1.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c47c62c9cb9e30f706d5b903136be1d882d9fce5f262f4fed89211b0145fdfe"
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
