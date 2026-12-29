# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.42. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hive-v0.1.42-aarch64-apple-darwin.tar.gz"
      sha256 "b8af83d3303df92fcde7abe53dd27f5f9dc045421b2c7c8e48b18b113e5904ba"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hive-v0.1.42-x86_64-apple-darwin.tar.gz"
      sha256 "9915a9f368bbf510ee3d637df0cdb276dbbe1165ea38f4b4de67a6eb96f48a19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hive-v0.1.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d85a5f5e1550db0815d997b7a686844a8e7936f29a4c6644e3878f94d2fb7d84"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.42/hive-v0.1.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70a2602eba3bd5052f9ce11612537eba67db0126400a43bd4bfb09aa6e2cbc92"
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
