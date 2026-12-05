# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.18. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hand-v0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "633ddc14f2370708d6402b96b228140d7df9e8c644313efd38f59596fc5327ff"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hand-v0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "2cf4b5eae8506bfa593c33d8dc8fa3c662982d326ec47597c9e84b8816a39a0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hand-v0.1.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bb2f829f5555092e2a0d8809f08e018c84ce46bf88f01cf8c3bbc9387b3613c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hand-v0.1.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c76b459389bad5189523766542c00d21bb554cef57be4212faf3d18d444954f4"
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
