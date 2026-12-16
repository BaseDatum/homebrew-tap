class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.48.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.48.0/theuth_2.48.0_macos-aarch64.tar.gz"
      sha256 "fced0ab9390a342f6998bf924a0c963930e9934566d69a96afab982c4f50fc65"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.48.0/theuth_2.48.0_linux-aarch64.tar.gz"
      sha256 "04ea09051fa5babd1565c6e8c9084965f1f9eb03abe6d597998513ba4bd2260b"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.48.0/theuth_2.48.0_linux-x86_64.tar.gz"
      sha256 "1170208bcf26819f1784ed9ba9d40e6ebb13ccc65a978fb6e27e5737a479ee91"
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
