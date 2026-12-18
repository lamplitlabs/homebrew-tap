# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.31. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hand-v0.1.31-aarch64-apple-darwin.tar.gz"
      sha256 "a375a11ef799e4e2aeac1e8b5a872c0719c858188a4e0033b3d84f25fc7cca2c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hand-v0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "12b5ae1c9ad0c5bbad5e26ffce638b236fcd772a0067460ccf8371dbbdfc192b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hand-v0.1.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ff2c401568f28e95fda9be74aa568cd3353475424b00b84cb5b20e4d28b3ef4"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.31/hand-v0.1.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d42a8a07f6ff4c31bec827defd3391c6d5627e72a5211b0b0d91759aafcf62e0"
    end
  end

  def install
    # The program goes in libexec with a marker beside it, and bin gets a
    # link. The marker tells the program that Homebrew owns the file, and
    # gives the path that names it from one version to the next.
    libexec.install "hive-hand"
    (libexec/"hive-hand.managed").write <<~EOS
      by=Homebrew
      upgrade=brew upgrade hivefleet-hand
      path=#{opt_bin}/hive-hand
    EOS
    bin.install_symlink libexec/"hive-hand"
  end

  def caveats
    <<~EOS
      Join your Hive with the line its console shows under Machines,
      Add a machine:
        hive-hand join --brain URL CODE

      Upgrade with `brew upgrade hivefleet-hand`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hive-hand --version")
    assert_path_exists libexec/"hive-hand.managed"
  end
end
