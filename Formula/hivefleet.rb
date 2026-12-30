# Written by scripts/brew-formula.sh in https://github.com/lamplitlabs/hive
# from the SHA256SUMS of the release v0.1.43. The next release writes this file
# again, so a change made here by hand is lost: change the script.
class Hivefleet < Formula
  desc "Self-improving harness for coding agents that runs on your own machines"
  homepage "https://hivefleet.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hive-v0.1.43-aarch64-apple-darwin.tar.gz"
      sha256 "f90252a024971ee38598c98500c83ae4d9d0c395f26f2b16faa6c4e269b619d7"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hive-v0.1.43-x86_64-apple-darwin.tar.gz"
      sha256 "2813725259be62c34f33f5ef87c1c2767a6bdfdb79031b3ddf0e6d63618f376d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hive-v0.1.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d56a8ffe1d1e4188191b2088fcfcb0fc6bc7c0f58cfd9fb8ac01854bbab63dc"
    end
    on_intel do
      url "https://github.com/lamplitlabs/hive/releases/download/v0.1.43/hive-v0.1.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94a8ec956e3cc3b6f051aaddf4d6e5e75945d0ef2717b7e84e81a2f2e11e2504"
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
