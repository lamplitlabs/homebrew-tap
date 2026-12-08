# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.21. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hive-v0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "8b4f2815c4abe20e99fe354b7704af11cdd70994301d9ed5e535aab857ba56cc"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hive-v0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "349a8048056eb4f6a62a3e7ba28fe174758d2c38826e778991577598315e8640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hive-v0.1.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "092586b712b897179bf3904ef6cab373eefa73a801dc4d8d690ad7e0758b64b1"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.21/hive-v0.1.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed2c52e80455d80223da39db1d492ed1fe37abc86bb4aeb6a5e3da539d4bf9ed"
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
