class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.38.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.38.0/theuth_2.38.0_macos-aarch64.tar.gz"
      sha256 "48138b0805000b1da015036067b13d1d9ed3f8dddc3a2612eb58d535c0f66f65"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.38.0/theuth_2.38.0_linux-aarch64.tar.gz"
      sha256 "c562cd9d959986790519c9c9fb90f359711c32cec165eee33e49cd78f4aa8f27"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.38.0/theuth_2.38.0_linux-x86_64.tar.gz"
      sha256 "ef265b90a4caccb6cda00652e79c6928082dc65613a48bc4472f08c015cdc98b"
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
