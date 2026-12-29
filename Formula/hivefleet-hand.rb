# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.42. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hand-v0.1.42-aarch64-apple-darwin.tar.gz"
      sha256 "0da90ba65abb65950dd27e329cc3a96726e8d17275812424c97e6e28c5804853"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hand-v0.1.42-x86_64-apple-darwin.tar.gz"
      sha256 "5c2bc7b29549ebdbc76f40af9eb9996e46b72afef70a6c1bda171083d47b917f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hand-v0.1.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "591a52bf1e4f65838219dca7dae83d48789e51fab363e04af1b5c3358f7ec990"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hand-v0.1.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7024a5c8b2aa4191d505b288574c4d99af253799a61b14e7c13123292f2c54b6"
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
