class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.35.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.35.0/theuth_2.35.0_macos-aarch64.tar.gz"
      sha256 "0fb438a319c6cd4752525f96a71de709c0af734e7c79dfd45ad01cf09f86a515"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.35.0/theuth_2.35.0_linux-aarch64.tar.gz"
      sha256 "735879ea8d03bf49afe30f9ba90ff361e322226df8b66354b880616f68f5c223"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.35.0/theuth_2.35.0_linux-x86_64.tar.gz"
      sha256 "f7fdde761d8f46558bd5c2db99869bb805b9aa9f00f618fbf1db924fab94d132"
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
