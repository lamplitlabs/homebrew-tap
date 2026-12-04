# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.17. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hand-v0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "2e4259002de54bd19fa5d8366bda3c24e6b1caee7d56bf0d19b8b72a789e195e"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hand-v0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "d23cb3068fb22cdf425fbf637359694ac18375445038593df3cc7a2850dfa9de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hand-v0.1.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45279dc7c916156904071e3729f705abe28c909f20195fd81482c208d47b27a3"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.17/hand-v0.1.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0485ced6b353784541aec8669548a1d3aa015da0752b0d327ed73108f6037203"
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
