class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.36.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.36.0/theuth_2.36.0_macos-aarch64.tar.gz"
      sha256 "4e6bb4cf7ad7ad8e8a7ab39574a5f59ad75664588c3dfc7229a0d73280c4a19a"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.36.0/theuth_2.36.0_linux-aarch64.tar.gz"
      sha256 "f48732c6cc431e5d93c9e2f4a35324910d501c2b827db9b62fb252c462a4e3ab"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.36.0/theuth_2.36.0_linux-x86_64.tar.gz"
      sha256 "a6493f62dd6bc60b30b14192e37b1f83250ff539222dbcca6016bfabf15624f1"
    end
  end

  def install
    bin.install "t"
    # The helper `t` looks for next to its own resolved path: theuth-app-parser-<library hash>
    # (design doc 46 §2.1). The documents helper is compiled into `t`.
    bin.install Dir["theuth-app-parser-*"].fetch(0)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t --version")
    helper = Dir[bin/"theuth-app-parser-*"].fetch(0)
    assert_match File.basename(helper).delete_prefix("theuth-app-parser-"), shell_output("#{helper} --version")
  end
end
