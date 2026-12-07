class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.42.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.1/theuth_2.42.1_macos-aarch64.tar.gz"
      sha256 "20a5e32e2a9497afce137494669cf364fc66be5c561b975a18f819c0c2015cfb"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.42.1/theuth_2.42.1_linux-aarch64.tar.gz"
      sha256 "38a29ae232bb4eabbc54e6747ce9bbdb405195c3f5fb4db0456eb7198d2096b7"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.42.1/theuth_2.42.1_linux-x86_64.tar.gz"
      sha256 "b899626c444be85e64ca9d93ffc56648b0ce0d4f1580993cf7854d244dabc98c"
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
