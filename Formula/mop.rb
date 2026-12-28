class Mop < Formula
  desc "Checks Kotlin and Swift code against your team's guidelines"
  homepage "https://github.com/filwiesner/mop"
  version "0.1.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/filwiesner/mop/releases/download/v0.1.5/mop-macos-arm64.tar.gz"
      sha256 "15b83dce9c02693fc99f93f734086381cd42c800cb005716bc51995ac9d6deb8"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/filwiesner/mop/releases/download/v0.1.5/mop-linux-x86_64.tar.gz"
      sha256 "a177e65a701da84d452b77c03bebb4137852f86226a055d126a4ee03e843189b"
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
