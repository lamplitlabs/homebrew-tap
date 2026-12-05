# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.18. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hive-v0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "3b006848e123dd50654331f4e7caa03a9f23393c8e9f14537b37d5a369b60716"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hive-v0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "b440901f14a048243d981dc072fde28744f0fcb20ac2080b57b969cf14dd2e82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hive-v0.1.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3ccbbd1e38d4adec4e1020598206f985790d05a4c1f8bd28521ea58f44c00dd"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.18/hive-v0.1.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d74659bf552f66dc2bf6fe6b6c2208c006b8f1746838c79faee2970b512a0de5"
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
