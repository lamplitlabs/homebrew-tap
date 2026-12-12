# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.25. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hive-v0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "bb43c5edb711916b93962817bc7553bfd848bc20c8bd83b4dc54ab85f3210a5c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hive-v0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "7b27ac4b225957ca2644108654c7449c6351785696446111767520c2dfe082ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hive-v0.1.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba4dc7af7b307cfd778b7dfbe2ffcd0d6b2a08a5091df664bbdf59e90b2cac90"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hive-v0.1.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e66fc4aebb56c58c71ad0df9caa60d0ab1273b82880800f755ad6d3654572f64"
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
