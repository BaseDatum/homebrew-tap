class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.43.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.43.0/theuth_2.43.0_macos-aarch64.tar.gz"
      sha256 "e7e4732e5cda9a440e1c83ceb577f27a10ffad4ab19820639b8ed7f7a69028a1"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.43.0/theuth_2.43.0_linux-aarch64.tar.gz"
      sha256 "6ab6b020a6a2aad871991553aca21e502f599b3794cc1f2067e63cf87f3bae49"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.43.0/theuth_2.43.0_linux-x86_64.tar.gz"
      sha256 "a32e0780ef65ea2be04fb8777b40964352205c6d1a5559756ce3d040d92f02cd"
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
