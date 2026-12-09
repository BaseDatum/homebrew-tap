class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.44.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.44.2/theuth_2.44.2_macos-aarch64.tar.gz"
      sha256 "3d89bc834f6e7ca842180e9037b3795e9a5c26efa5ff076d1290ed803c10861a"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.44.2/theuth_2.44.2_linux-aarch64.tar.gz"
      sha256 "a85b4d447dd952cb8e48b7611ba5861cb67929178dff28d65cb21111e5334153"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.44.2/theuth_2.44.2_linux-x86_64.tar.gz"
      sha256 "f0e85064bdd0df5f6027d517f764cd99e0cff51c835ad33c1b3b7e68f2676052"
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
