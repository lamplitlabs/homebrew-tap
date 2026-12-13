# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.26. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hand-v0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "f1823a51431f805afc9d77ca13062980f228241375f6a08a5098e0ed65991f76"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hand-v0.1.26-x86_64-apple-darwin.tar.gz"
      sha256 "29f5ada54abc1513caa502ed1832c34e4940e0b9783bc2c8c85fb51a25c5857d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hand-v0.1.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40b0f958f710abb8bbd8899d99d3eddca15b076ca7cc46e9f8ab8aceb081c537"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.26/hand-v0.1.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd3d5c8db6d4ecf144df5348b8f5692c67b10fddd8876ac5f3634debfaaa523f"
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
