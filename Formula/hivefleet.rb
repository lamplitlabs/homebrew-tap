# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.33. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hive-v0.1.33-aarch64-apple-darwin.tar.gz"
      sha256 "dc1658bf9ed6a9517e752f134aa910cc84eb85926d2966a1b474a5816a098773"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hive-v0.1.33-x86_64-apple-darwin.tar.gz"
      sha256 "b72100c6112ece5e1e1ff399283f533b6b65ae167d838b4c914d483be386c367"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hive-v0.1.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d275ac2d68992413605858ab6e8178742855fd9cb927ffca0be3d7bf459d1c2"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.33/hive-v0.1.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8632f73dbdbe457604c868089c89da67025a9d26b0b50f23a3e9d4b50d7361a3"
    end
  end

  conflicts_with "hive", because: "both install a `hive` program"

  def install
    # The program goes in libexec with a marker beside it, and bin gets a
    # link. The marker tells the program that Homebrew owns the file, and
    # gives the path that names it from one version to the next.
    libexec.install "hive"
    (libexec/"hive.managed").write <<~EOS
      by=Homebrew
      upgrade=brew upgrade hivefleet
      path=#{opt_bin}/hive
    EOS
    bin.install_symlink libexec/"hive"
  end

  def caveats
    <<~EOS
      Start the console:
        hive hub

      Upgrade with `brew upgrade hivefleet`. `hive update` does not replace
      a hive that Homebrew installed.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/hive version")
    assert_path_exists libexec/"hive.managed"
  end
end
