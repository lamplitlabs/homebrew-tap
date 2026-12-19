# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.32. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hand-v0.1.32-aarch64-apple-darwin.tar.gz"
      sha256 "2032c28fcab44239cd18bd7875d4ffe274a152703c6d295dfba1eb2c6b0605ff"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hand-v0.1.32-x86_64-apple-darwin.tar.gz"
      sha256 "96d2482f3c788b9e1241531c29276d2d7623d74cf92a5310582938f99d31d133"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hand-v0.1.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6e19806715e24ed32805a7471f4bb93cf006eb65630ed89d7ba6329664f329b"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.32/hand-v0.1.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a89d934ababa97b3916f3bab67baf68109cbcdd9228dbe7fb76ae6f1d8ccce5"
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
