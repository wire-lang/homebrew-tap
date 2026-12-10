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
      url "https://github.com/wire-lang/wire/releases/download/v0.6.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "abb93f283e741f8bb3cbf1080f5ac79e37aab77f51cd96fff6cb94f3e3f2c367"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.6.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "850a1c730f5d44fc65e7308c3afb3226b6b3759855abb450fb91b95a1545d58a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.6.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7af705e293352d4241073a53851225e176421892197d07335b6d3a9fe79e0cf"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.6.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5e7e89bc316cee83bc244b8b53eddd8640eac57dbee0342eb92d9f26adf4b63a"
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
