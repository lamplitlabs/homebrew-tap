# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.25. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hand-v0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "239d061277bc3f7b41830537be05dfae318c0c142d14509a5a65a0f87f77830d"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hand-v0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "18088517b1822f7bf5b85e1a2151d1015e9a0eaa6380fccba2bc877bf5e20de2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hand-v0.1.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a43d8a61937f5333b7a764627ec4a8d4ad8b2cc1ac43484e89f24915a22c2c8e"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.25/hand-v0.1.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca653fc51c7f9012fc6437afe509d1ba6f2e61fc929f2be5d3aa767bc1455ae8"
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
