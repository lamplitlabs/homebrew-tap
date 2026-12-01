# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.15. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hive-v0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "fd6699f94dbd9a95d45f419fd3eb605c1026785ba5556e71b94e21c02bbe1fcb"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hive-v0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "757cf4396e77e07be77f13f76c29f57e9ba83c78fe95b4ab6c4888edbd6b765f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hive-v0.1.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "915e4b9503d3b421dba2b1e120911ed1f28dc91c5c067efa48728f51f5191bdc"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hive-v0.1.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4d299d8756ce231447ac6240fe733f5bdd2f90977c193a52e53506781636127"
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
