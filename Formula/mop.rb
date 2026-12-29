class Mop < Formula
  desc "Checks Kotlin and Swift code against your team's guidelines"
  homepage "https://github.com/filwiesner/mop"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.1/mop-macos-arm64.tar.gz"
      sha256 "0e83d04920fe4a2ec17f3db4cd3902f752dd8ea07dbaebb8c15c3eef5c8ef7f8"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/filwiesner/mop/releases/download/v0.2.1/mop-linux-x86_64.tar.gz"
      sha256 "3f4f0349e4afc8fef4d96d3316e09317b5d6a5f794b9815db134f49f7fadfbc0"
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
