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
      url "https://github.com/wire-lang/wire/releases/download/v0.1.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "6b79bf4e2264b4fcd780195d5cb16631eca6597466f418c890701ac798d54e89"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.1.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "cef351482a71ca2056bda2991ab2139ac3a60c8acf96454d9541b2dba11efbf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.1.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fb7f12fd507e1ac00c50bbdb2c3f07b7ad86ac9aa1f5f8fbb1fe4d20a1ef64b"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.1.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12a70a94761430b5fc1df3c0194d70e0bde9423371b17ab0676e7b608c3cd64c"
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
