class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.34.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.34.0/theuth_2.34.0_macos-aarch64.tar.gz"
      sha256 "171ff028077e5e9d0c4388f176bba373d763bbe8c0ae0856f8c3b280ad7c475e"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.34.0/theuth_2.34.0_linux-aarch64.tar.gz"
      sha256 "cdd4c8ea21275b88f82b55d32394c4ff1ed49d7ea3c94abc944fc6367a6b48e0"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.34.0/theuth_2.34.0_linux-x86_64.tar.gz"
      sha256 "d421f675d4b48042b34772feb9c1aa246a0eaccda7b7df42621b9d9c0d7c2780"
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
