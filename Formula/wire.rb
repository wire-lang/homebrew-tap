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
      url "https://github.com/wire-lang/wire/releases/download/v0.9.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "225914756fa8f76a33088b888e9ce7ccdeb4f89e08716ac33c3b982396104238"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.9.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "5aca893858c2b64145fc349de9ba748acbfbae41867c029577659b3cda7fc147"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.9.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d64f736ea67d88da7d694e783b131eac7d078ce42fef56e75c3bc93b49965c5f"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.9.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "803d5b4faba1e58e195fa2da3684d352209286e9c052339d856bab2dedb492ae"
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
