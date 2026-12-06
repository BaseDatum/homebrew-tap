class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.41.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.41.0/theuth_2.41.0_macos-aarch64.tar.gz"
      sha256 "55c5ce118dd1b7bb2a63b03d74c2243534295e4efab4c7b5e9742584b5ba3c10"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.41.0/theuth_2.41.0_linux-aarch64.tar.gz"
      sha256 "846e55a6ea833b5bde80cb70d23fafbe8c0e222a302f4a6e397e65ee88732fa9"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.41.0/theuth_2.41.0_linux-x86_64.tar.gz"
      sha256 "329497d3cb06431a117b6c88df04e96e0487ad16c0201e369a5bec32bc4ea00d"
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
