class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.41.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.41.1/theuth_2.41.1_macos-aarch64.tar.gz"
      sha256 "8708f6d42a4c1d2fccaca0aa0ec68551afe47feeb56c57e098b7ac8529b00c58"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.41.1/theuth_2.41.1_linux-aarch64.tar.gz"
      sha256 "4a5b03ad9748c2a2d7b8dab0e97d1ed420855c0066641ef0c465aeac9b936060"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.41.1/theuth_2.41.1_linux-x86_64.tar.gz"
      sha256 "94ba35023d074961c01b9c3093726fad46b638aec47975684c8cc47b6ede17fc"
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
