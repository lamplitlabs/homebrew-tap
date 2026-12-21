# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.34. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hive-v0.1.34-aarch64-apple-darwin.tar.gz"
      sha256 "ba14fa6ab783c91da8a34723d04533372b6354bea5f191f962a7af6b1ea1abd4"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hive-v0.1.34-x86_64-apple-darwin.tar.gz"
      sha256 "30a39d76cd52f29d9f81f23fa261cc55d235d5b267af804019f8bb71d3a5f8f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hive-v0.1.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c92304849bf173bc82515c4c298e4f888db27b3d9928104840c9573035ddbd1"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hive-v0.1.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74f1630c01d496db79aeb12fc62b56c4eb72670e1562f8ef8707d662223f0ece"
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
