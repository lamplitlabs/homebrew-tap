# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.43. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hand-v0.1.43-aarch64-apple-darwin.tar.gz"
      sha256 "7a2b9c87c828120b30f886baf6a2392af49984bcb02987db306cf4102197a557"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hand-v0.1.43-x86_64-apple-darwin.tar.gz"
      sha256 "9cc640c94778f824277fbce98396dffd26a21619137f4ddef29655696fcb508f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hand-v0.1.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "240c6a9a522d433c7563111538896d0059c6dd80500cb7a2aa7622f4ed0c7e03"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hand-v0.1.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4de36374201dd5cf9176910af87df3ce52c71423795ac9cb1d70643358662a4"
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
