class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.45.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.3/theuth_2.45.3_macos-aarch64.tar.gz"
      sha256 "a1c3b609c46f3c0a6f58018bcb634c1ca5a98c2cbc386ef704be082ec4dc7671"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.45.3/theuth_2.45.3_linux-aarch64.tar.gz"
      sha256 "351f111d51802e916c75306e60e6c7a1ad8d52d6f5eebe1452d72511d5a1f1d3"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.45.3/theuth_2.45.3_linux-x86_64.tar.gz"
      sha256 "43d6e8094e987d62a90f0b94792449885861c59a729190db0d251f17f9d895e4"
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
