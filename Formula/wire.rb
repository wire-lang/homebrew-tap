class Wire < Formula
  desc "Hardware description language that compiles to Verilog"
  homepage "https://github.com/wire-lang/wire"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.2.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "f046692aec007bba1e9c4f53a122dc184748b9f7198be8e67ea95945afbb4260"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.2.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "dfefb86e0d01249016e9479aed2ea14a1f59f222e38dd931792001d5e03880bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.2.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f47360afe389efc365b32dd691fff502abe25864425a1929e013a7f9af6a2be"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.2.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47c9ce010ab00a50537384e8ea9ba5e7e9bea965d004b826e4b8ccceb307bcf0"
    end
  end

  def install
    bin.install "wire"
  end

  test do
    assert_equal "wire #{version}", shell_output("#{bin}/wire --version").strip
    system bin/"wire", "new", "blinky"
    cd "blinky" do
      system bin/"wire", "check"
    end
  end
end
