class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.46.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.46.0/theuth_2.46.0_macos-aarch64.tar.gz"
      sha256 "7a37ecaf561fe4508a804383cec152a52f9eeba48628f5161e999211da7343b4"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.46.0/theuth_2.46.0_linux-aarch64.tar.gz"
      sha256 "ed290ecb60c2aa0d30fdd9b21677861253818e0580fc37d13c506699fefdd079"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.46.0/theuth_2.46.0_linux-x86_64.tar.gz"
      sha256 "9549c9421740b884d8d4baa26db93ab39a62fb452ffa915c06ceaa1180026f40"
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
