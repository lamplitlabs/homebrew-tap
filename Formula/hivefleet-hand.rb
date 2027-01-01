# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.45. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hand-v0.1.45-aarch64-apple-darwin.tar.gz"
      sha256 "8482e034b5f5833442b46f6bfa9f34b974ec3c7b5b97ead1be02f3233248ad27"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hand-v0.1.45-x86_64-apple-darwin.tar.gz"
      sha256 "1dc5054dd60c52d1c6db62643c937bb09a4776d95ad5b82dcfe41ff8493caf02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hand-v0.1.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bea8b4703a37c81fb47fc66ce6dc0b1c1cdd964978d790099a000ebd89fc6787"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.45/hand-v0.1.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f36044a710fa3fe7dac40a1cc673ac7d5a5e2ef568d9737ff580413848261eae"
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
