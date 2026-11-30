class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.33.5"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.33.5/theuth_2.33.5_macos-aarch64.tar.gz"
      sha256 "c01fdde671a57bae7e7068f22ec664f1104c445064a9d5a3c64d9999b15c9e99"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.33.5/theuth_2.33.5_linux-aarch64.tar.gz"
      sha256 "90b97ddc683de591d6362878f497d69edc288ab771431f774b54489b090571a2"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.33.5/theuth_2.33.5_linux-x86_64.tar.gz"
      sha256 "e2fc7aa99097d8d727e3445474f50dcb1cb6eb0d24c86ffe28bcfdf1bbe6544b"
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
