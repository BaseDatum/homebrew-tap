class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.45.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.2/theuth_2.45.2_macos-aarch64.tar.gz"
      sha256 "3d6d5d24f75a3151a5393eace1cdcfc4450ae97248a03e59ad8a3480f42b4323"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.2/theuth_2.45.2_linux-aarch64.tar.gz"
      sha256 "5ffc7d4d3749b343a43936104922156ec449ab4357ddb338319419577b07865a"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.45.2/theuth_2.45.2_linux-x86_64.tar.gz"
      sha256 "af363ddec109602092dbf9138f396cd67b6494ac8daddce86c475c52837336ba"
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
