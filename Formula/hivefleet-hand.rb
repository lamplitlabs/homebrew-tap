# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.23. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class HivefleetHand < Formula
  desc "Small program a machine runs to take work from a Hive on another machine"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hand-v0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "5fe6c9e262a697d52f9a9034cd2a09566501c753f491e39c5b7feac020bfe178"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hand-v0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "8dc750d18bfd5f02f22d2bc7f1bd7ee8da5b3c0a642444bd498ba5330112ca40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hand-v0.1.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edab3329a1956ce7c144210ef119cda21befde983aa29c89f54a182adbe00c90"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.23/hand-v0.1.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48543fbb8247a4b061db8ede2720f1510864de1c2c256b7b60c23f371e5c8ea9"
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
