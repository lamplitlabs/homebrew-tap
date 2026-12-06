# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.19. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hand-v0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "37dfb77bb46eea0e9ec0ec62c4ecb85f9bb8a75e53c6d5d06d67ea6084811b94"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hand-v0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "8a7d0822b0a9a7187a05e22c41717d81d76cf429e802981acf9248a2bcded338"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hand-v0.1.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a6e30c4c6c64da61f28a22fbe57d467afdc4dbb6e645ae98363b302f1d99fe1"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.19/hand-v0.1.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af740f02f28af4be1e008f0b2b7b434b93690e30d6b9d94977b7901dcd4a71e7"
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
