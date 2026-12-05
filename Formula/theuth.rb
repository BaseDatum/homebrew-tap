class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.39.5"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.39.5/theuth_2.39.5_macos-aarch64.tar.gz"
      sha256 "94631c60bbee80607cd6281b577349ea7e70715d9fe359bd50057a21f4a4422d"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.39.5/theuth_2.39.5_linux-aarch64.tar.gz"
      sha256 "93b27708a96409167bfb3003c94ab54236ccb922ea1a16ac9403776753af1b2c"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.39.5/theuth_2.39.5_linux-x86_64.tar.gz"
      sha256 "fb382854e6f45fa94a81b91db19a3a759f9e1686ad591a252da12681e12a0cb9"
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
