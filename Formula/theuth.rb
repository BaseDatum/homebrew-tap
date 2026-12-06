class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.42.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.0/theuth_2.42.0_macos-aarch64.tar.gz"
      sha256 "bd373e5d3c08f0a6084284fcbf39e1c97410177163c6f36d7f80328636d2fed0"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.0/theuth_2.42.0_linux-aarch64.tar.gz"
      sha256 "b65a61e3ea88dcd72f03348548f19f0054cf2ec8dca66f2b5e414d3ad8fb7118"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.42.0/theuth_2.42.0_linux-x86_64.tar.gz"
      sha256 "5544a54c3aa5469be804f6dc1697cad73c166c50514e5d2a554dd5ee901533a8"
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
