# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.16. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hive-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "9b5a0b0d1f1a5d13a4c837f667385b56b71188ec7688cf762a6bd2760628c18e"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hive-v0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "9d3da7639de53826b71ec45bc21b8b80b5976242e2383339b885bf1744bb858a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hive-v0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ebd6a028f30d9996f96feee419398becd65e512cae3510897f1f45e0f6cef53"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.16/hive-v0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40a859dfcff01258e23e3c66827ab201fdeff7e32752d26bbd4c4c0d1d9128c9"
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
