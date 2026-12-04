class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.37.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.37.0/theuth_2.37.0_macos-aarch64.tar.gz"
      sha256 "1e949a78524cc0829eda71b45b6cbe230c8417dab5179a14376f31f32c8b429c"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.37.0/theuth_2.37.0_linux-aarch64.tar.gz"
      sha256 "86dec86a35c7d302385ca0e310fd8a81212b2d06b721b4c1bb29c89a9b054e3f"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.37.0/theuth_2.37.0_linux-x86_64.tar.gz"
      sha256 "723916a1fd414924a4c9a374d6f23926828c24f66fd351df2bd7eee633ca52b8"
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
