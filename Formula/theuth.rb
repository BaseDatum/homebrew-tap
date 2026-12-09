class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.45.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.0/theuth_2.45.0_macos-aarch64.tar.gz"
      sha256 "32ee9130d364adf50a261a86791ccf66d3b557b6f37b52e6f9c2fce67c2aaf00"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.0/theuth_2.45.0_linux-aarch64.tar.gz"
      sha256 "e02b197b111eed6248b3d18588c75e7aa634cb3e955798ca3c2c700ea2e5479e"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.45.0/theuth_2.45.0_linux-x86_64.tar.gz"
      sha256 "d596e25d0cdeb43ec3469f9b7a8215c947b4ca7c89aa61636fa5b5409d575137"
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
