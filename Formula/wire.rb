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
      url "https://github.com/wire-lang/wire/releases/download/v0.4.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "8b190c9211e4e2abcdd6f7b14b327f9ed583809414003ed3a1640e7a76a7fb55"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.4.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "8ad466f6060e54ff9f1c9d1b738edceb40db5d295d43583b2aa890062d3e91c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.4.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b820bf367901152ce86db86970bfba8b5ae5e69f4a4064fdf1a7c6ac6235745"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.4.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee82f41bb12b5bc214bcd6ca35d1a0db0e812ce05b08c64839812178a0306ea6"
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
