class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.44.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.44.1/theuth_2.44.1_macos-aarch64.tar.gz"
      sha256 "e1bfd43c152dd9dd0065cc23d9275ca02829dee175dd454a9354b373347a735e"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.44.1/theuth_2.44.1_linux-aarch64.tar.gz"
      sha256 "d58ae344448161e5ad1266a3cad89a5269866279a6681a36dd84f3c5fa771239"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.44.1/theuth_2.44.1_linux-x86_64.tar.gz"
      sha256 "e52033c4d4c0d473d25224c1b37edd8369ff576e20cb2dd8524bc89d29a9f770"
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
