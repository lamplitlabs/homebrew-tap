# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.15. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hand-v0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "f0661ddf712c4edd5a68e0e3f25617edf7ba98e4e40d0bdaea026a0d9e3cef69"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hand-v0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "2a5e3211204fb443d4c9ad2b57563b0aedede192008c075b402bc9db51eada10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hand-v0.1.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9714f05e70eb555641f81e2834bc7e66510618c6c82a09c14f67f4cd66a105d7"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.15/hand-v0.1.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7fbf976b554c9a3a4bd3d4d95ea9173e48daa40cef0876bbdc7e8364a599533"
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
