class Mop < Formula
  desc "Checks Kotlin and Swift code against your team's guidelines"
  homepage "https://github.com/filwiesner/mop"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.2/mop-macos-arm64.tar.gz"
      sha256 "ca0ad5b22b0155f0192c974d4732026cf09e73a8d57d42b8e45638c61063e692"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.2/mop-linux-x86_64.tar.gz"
      sha256 "dab093b89f51588e5d625bfd7d83946cd81716c7658d966838e903aff6924e7a"
    end
  end

  def install
    bin.install "mop"
    prefix.install "THIRD-PARTY.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mop version")
  end
end
