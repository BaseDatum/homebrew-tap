class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.47.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.47.2/theuth_2.47.2_macos-aarch64.tar.gz"
      sha256 "8d4b8c3cfc5b90a51849cd8608802290603feeb342b6be652ad44efe7bc9d079"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.47.2/theuth_2.47.2_linux-aarch64.tar.gz"
      sha256 "d3003b39ab2fedcb01acbc1c1edaa7eccaa39d30b919ff0dfb997c092b1fc267"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.47.2/theuth_2.47.2_linux-x86_64.tar.gz"
      sha256 "0ace7c1fecc1fcfc5e74c86dba05ce392d792c353c98a99086150f7daedad4ec"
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
