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
      url "https://github.com/wire-lang/wire/releases/download/v0.7.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "a24c20c07febd255814f946d8991d1b088b6b614e40142662578ad801a56c0a4"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.7.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "2561703dd56047cf2142538890585b36ae49aff0361037d5293e0b66d73ed26c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.7.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "493bd23c6c1d0f6c8b3e59ddee0036b8c47e00c52dd5242e299df4b20a66867c"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.7.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b5a305210bc2c578edb1c077b3c91c2458ed3d77d8cc085f720b23fef14fdf1"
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
