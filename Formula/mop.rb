class Mop < Formula
  desc "Checks Kotlin and Swift code against your team's guidelines"
  homepage "https://github.com/filwiesner/mop"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.0/mop-macos-arm64.tar.gz"
      sha256 "8b9cc88019cdbf85c29a9f2721c178f053a3743f22b82df3ef014f2d931d65bd"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.0/mop-linux-x86_64.tar.gz"
      sha256 "280647f51ba6aac2eefc3abbbdd5eaab4ab94bda3b042cad332a4f9e74b6ed56"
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
