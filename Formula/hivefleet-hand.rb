# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.37. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hand-v0.1.37-aarch64-apple-darwin.tar.gz"
      sha256 "5ae1335e1bb4e1c0c59e186a6222e41e15d9b36ac5a783f9da41da07aee929d6"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hand-v0.1.37-x86_64-apple-darwin.tar.gz"
      sha256 "f7040a807f44b136e47f9833be7a4e2b6ed7599c88b614d6f0233fbfb7543e77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hand-v0.1.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "621274155d9be1847e053e31459e1f0792b5463f17cdf00f926f9c795508e03b"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.37/hand-v0.1.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06929ca54a56d462129b3785fe92b6eec15e4cf3b0805b83316ed2f55243ef72"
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
