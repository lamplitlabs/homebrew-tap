# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.16. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hand-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "ac6774bdd41c5ce46021010f8fa0db8eba8886a368714663a16488ff1a3d6c80"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hand-v0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "5a30a8a27c2de6989a2f37f6922c987532535983d449b7fe8d4c3c066b561b57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hand-v0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1e7abc90ca4e96648a0714de02dcdaf8f67b614fedfd7c3ad4329eb400fa313"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hand-v0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92b887b2543fd9fa793b8670377855e158a6d6d4e92bdb1801522f299e1a77f4"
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
