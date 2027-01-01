class Mop < Formula
  desc "Checks Kotlin and Swift code against your team's guidelines"
  homepage "https://github.com/filwiesner/mop"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.3/mop-macos-arm64.tar.gz"
      sha256 "5bbe8805a58dbab21d754d06dd71b70a3025fc127382febfcf126a00e3179c3f"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.3/mop-linux-x86_64.tar.gz"
      sha256 "cc138073890223d3bc5c4cd6cc498d5eaa6c4455fabda114f32a2894aede5968"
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
