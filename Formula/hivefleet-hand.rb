# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.34. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hand-v0.1.34-aarch64-apple-darwin.tar.gz"
      sha256 "9a0420240af8e3dbf750fcf292f48f8e6816e775a7838e6da2256dff7ccab73b"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hand-v0.1.34-x86_64-apple-darwin.tar.gz"
      sha256 "f215e2e063bf1f4178093f982561c58fcfd7184362b0bd17ea2c8e85162d84d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hand-v0.1.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c22ae4be8172373a9b9c31da4a2b04ab95f384dbc243addc826f01ffb711fd6c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.34/hand-v0.1.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc609dc6f02fc9c120ac299f307622f03308f5c7b1742f2b42cc271b20d2f15e"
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
