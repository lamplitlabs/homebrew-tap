# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.33. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hand-v0.1.33-aarch64-apple-darwin.tar.gz"
      sha256 "5f8c84857de3a4499338bb811fb34f5570a4232cea4b42870997519edbcfd5d4"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hand-v0.1.33-x86_64-apple-darwin.tar.gz"
      sha256 "8e5f683b07370456e8e18bf066634bc0e22c6cb0c50c0c4af893d555387ad1b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hand-v0.1.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "177fe49df79b235b2f231f050bbb1f2a87b2c343a7781245c9a0675a7d89db32"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hand-v0.1.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffc5417920c56cbf91f85c08f1fcc1639b16daf251bb6321a40ee132a84503ea"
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
