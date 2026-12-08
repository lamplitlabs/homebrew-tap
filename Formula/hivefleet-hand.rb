# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.21. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hand-v0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "0b5622ac28b5c66ff486574f54628e7366ffe2b4bc50196eca5449610894dce9"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hand-v0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "58bd943c0091a2d7354300c8d752b4ee5663878c49d5454331dbc3948ee98b74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hand-v0.1.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cda6f7003d85504e5780083fb065155e3758f0cd054279f00aec5342bb61d24b"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hand-v0.1.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "369f5c40ddd16ca680e7bde102b121d381a85456b79e2ab1326cb32dc1cbb747"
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
