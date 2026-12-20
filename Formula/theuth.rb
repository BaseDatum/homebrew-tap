class Theuth < Formula
  desc "Harness that does things for the user"
  homepage "https://theuth.io/"
  version "2.50.4"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.50.4/theuth_2.50.4_macos-aarch64.tar.gz"
      sha256 "a1f2e2e0254c48fc0e5276fc793bfcd771ceb64db1696fbe2feeda292a5dd43c"
    end
  end
  on_linux do
    on_arm do
      url "https://s3.rwx.dev/theuth/releases/2.50.4/theuth_2.50.4_linux-aarch64.tar.gz"
      sha256 "0eba639a00b25ddd7323a0293a8bd121c45c38b723c812edb4c991ea1f47578f"
    end
    on_intel do
      url "https://s3.rwx.dev/theuth/releases/2.50.4/theuth_2.50.4_linux-x86_64.tar.gz"
      sha256 "cce4b51aa413a0b8de85c179ba8611e933145cca3bc30cc75b9a17a7e4095b6e"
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
