class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.49.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.49.2/theuth_2.49.2_macos-aarch64.tar.gz"
      sha256 "dcbca62ec9d85ac2b995048bbe4bfda139edddaabb3343af23d4b6e302abb05c"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.49.2/theuth_2.49.2_linux-aarch64.tar.gz"
      sha256 "82db617e067f47c6b181b1272ea7b1c89a1cdc230f7b006fe60c4453c93d0154"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.49.2/theuth_2.49.2_linux-x86_64.tar.gz"
      sha256 "c434f7898ab4cb795481b7c3d27d824bb2de56cda4f30df3434f8104df6b70b0"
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
