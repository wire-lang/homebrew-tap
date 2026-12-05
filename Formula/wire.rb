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
      url "https://github.com/wire-lang/wire/releases/download/v0.3.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "101fa352d7497ac531c8e303c82b9205b261242eea1b71e27eadf042428f36ad"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.3.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "a0e995bddebcff684713d724f8a1c0e6455b93575114a28fa98f684f19a3adc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.3.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20aa150bec13f967f1cbb38b10ca38b9fc775538d62fe3eff19265c6134485a0"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.3.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8dae0ed9925f3caea36e09589f81936b921dcdc70bfaac32fb6773e853b30495"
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
