class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.42.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.2/theuth_2.42.2_macos-aarch64.tar.gz"
      sha256 "a0bda6f075dc22277041f656ba9f36b062dfb64ee6ccc0a9c12aec3ddf9dd1d4"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.2/theuth_2.42.2_linux-aarch64.tar.gz"
      sha256 "f07a4e2433cb71fa2949c1f4d35289d4ae3ff59226000abc2be5e9d4b165a3ef"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.42.2/theuth_2.42.2_linux-x86_64.tar.gz"
      sha256 "f8b857986543f9263c49f0f8ac3d6bd9ec45e8c2d7f3c3cdd50b8f01bbb40f50"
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
