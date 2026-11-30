class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.33.4"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.33.4/theuth_2.33.4_macos-aarch64.tar.gz"
      sha256 "79c925855c4f556cff3339bcb67a7d9ab8f2ee396a3e13e3fafd923fa3bc6d27"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.33.4/theuth_2.33.4_linux-aarch64.tar.gz"
      sha256 "f7886e001c072cb97b04e84b52f4ccdf16b7b0cd8c0880f6e5703584e51452e8"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.33.4/theuth_2.33.4_linux-x86_64.tar.gz"
      sha256 "cf22e5c834c520f771cb9d1699a462b129369e147b4811da3039c05a61ffef6a"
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
