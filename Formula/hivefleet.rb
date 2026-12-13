# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.26. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hive-v0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "d01bc1320624e80df676dd2e62bd319f482e2473e9620e20a5c9bf093fac28f8"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hive-v0.1.26-x86_64-apple-darwin.tar.gz"
      sha256 "7f04fd908d350b5ecdd663d264f3b0e03937a21e09196c2eb87c718c1c8f30f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hive-v0.1.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32e48b791b16fc615fd4de9c1023b2da8f0b2a4f9278a5541ff30e55b5e9ba6c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hive-v0.1.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "854beb1747020cd0dac5e4425798561ab40cc9128ac9c0cb293e67e59fc80a00"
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
