# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.30. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hand-v0.1.30-aarch64-apple-darwin.tar.gz"
      sha256 "72dd52f373f897a5fca00295430fbf72b93e6f5f776feb74b0b9b96db065f273"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hand-v0.1.30-x86_64-apple-darwin.tar.gz"
      sha256 "7fb25bfe1afca31bf6023e45a301125db20d84ada1a13904fd6edc480108eb14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hand-v0.1.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d074320e78af1406c6397bf55da63d907ee34a1287089361ee5223314ce7ba17"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.30/hand-v0.1.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc93b1f8a0e0313c766c63520ba86b3d3a248641f54a1fccf83391d9b3484d49"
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
