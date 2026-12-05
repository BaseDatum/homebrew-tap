class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.40.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.40.1/theuth_2.40.1_macos-aarch64.tar.gz"
      sha256 "bdfd03d3ac0cb6b5afe8a8c7ddceda846100dc84a13251544af7bfc95eaa9ff8"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.40.1/theuth_2.40.1_linux-aarch64.tar.gz"
      sha256 "2fd74363c5caef41bda8576f02b5eab0f51fc389261f4e699469398602e1615d"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.40.1/theuth_2.40.1_linux-x86_64.tar.gz"
      sha256 "8500ab737486f19c7bc2fd46dd33e2a8f0297b136b06f5514723eb65f09f5976"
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
