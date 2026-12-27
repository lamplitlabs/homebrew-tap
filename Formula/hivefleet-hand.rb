# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.40. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hand-v0.1.40-aarch64-apple-darwin.tar.gz"
      sha256 "9433dd1278a5d0140219d85d0b4e7b30e143489290e860555e0e42716544b747"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hand-v0.1.40-x86_64-apple-darwin.tar.gz"
      sha256 "870aeeff945c908524b05775b6c1600089149f8f5bd5585789e97d9240df11d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hand-v0.1.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "302788f857dd961307af91e44e618e3c284f31af6e0c368345834005daadda9c"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.40/hand-v0.1.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a4e588f1656d18cee401fb159eacefb1a0399aedb6245d171985a3714dbf2a3"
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
