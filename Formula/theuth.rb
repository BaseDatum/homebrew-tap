class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.50.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.50.3/theuth_2.50.3_macos-aarch64.tar.gz"
      sha256 "08fc77f071bc9be933670f2b69284ae6683e15a0a65ea1dcd8279fb49b9da6ea"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.50.3/theuth_2.50.3_linux-aarch64.tar.gz"
      sha256 "709f8b435c4bb8fc7feddb2225306ef3fbdda2a5b5249ac44304b62f1aa4cc5a"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.50.3/theuth_2.50.3_linux-x86_64.tar.gz"
      sha256 "2fbb9923bc8365976eb01aca4aabf94afc245fea31e9e3599c99c1df31f805e7"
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
