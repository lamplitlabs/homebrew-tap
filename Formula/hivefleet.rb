# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.45. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hive-v0.1.45-aarch64-apple-darwin.tar.gz"
      sha256 "559aac936f3cc1a0d449dce45e1aa3276548fd175fd4192c5f4a7e48f8d278b7"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hive-v0.1.45-x86_64-apple-darwin.tar.gz"
      sha256 "59fd52a7d45b6aad28fd941147f127f84385ed39e7dd46930a9d355a0a546f52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hive-v0.1.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae623064243d261810044b288e7e373b92a6c8742802121d9d3d1059c423d747"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hive-v0.1.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "761f5dc22a9c8114186d1a7223b6443f5733d7a0da03485915736a791a366d03"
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
