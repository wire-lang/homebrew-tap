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
      url "https://github.com/wire-lang/wire/releases/download/v0.5.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "755096d27ce5cf83113ea5a2cccbb30bee6db79c079eb9e00c5d10fe26136ee2"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.5.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "c1cdfeb8395a24a1b65b4f89cf6b2a5c9c53e826edcafb61b233ddb8f03795ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.5.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bfb3a4db7cf35c236fe74fe27beef083ad3164d01f5b423524796464dca050d"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.5.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74580bfa6ee4fd12a4ca9988062ac3759928c61ec3bef86d5e8d75461822f79d"
    end
  end

  def install
    bin.install "wire"
    generate_completions_from_executable(bin/"wire", "completions")
  end

  test do
    assert_equal "wire #{version}", shell_output("#{bin}/wire --version").strip
    system bin/"wire", "new", "blinky"
    cd "blinky" do
      system bin/"wire", "check"
    end
  end
end
