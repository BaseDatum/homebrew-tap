class Tunzip < Formula
  desc "Standalone blind-edge tunnel client and MCP server for tun.zip"
  homepage "https://tun.zip"
  version "0.1.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/BaseDatum/tunzip/releases/download/v0.1.0/tunzip-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "eecef827c014fc7bdcad726a881aaa79385bda3e5294ca165b1fcc532df4d3ea"
    end

    on_intel do
      url "https://github.com/BaseDatum/tunzip/releases/download/v0.1.0/tunzip-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "87c5c809b43088b1a969bad7a92bcd3d0322c197a4df3354016c7ab2a0e5b2c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BaseDatum/tunzip/releases/download/v0.1.0/tunzip-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55d81166f25a4dd600babdb30e0b372f31f125f5fc03535db1a3132bf023c689"
    end

    on_intel do
      url "https://github.com/BaseDatum/tunzip/releases/download/v0.1.0/tunzip-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a031d9be3493f243397e66227aaa5f97cdb982501d3db5975f6d1c087551d01"
    end
  end

  def install
    bin.install "tunzip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tunzip --version")
  end
end
