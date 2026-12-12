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
      url "https://github.com/wire-lang/wire/releases/download/v0.8.0/wire-aarch64-apple-darwin.tar.gz"
      sha256 "b470111141660f154b203234a5af77a054416d8cbe7d20292c4e0691dab8cbdc"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.8.0/wire-x86_64-apple-darwin.tar.gz"
      sha256 "e8687a8c4ffc084f8bf33772f200117290adceaa4193e0988879cf1ae1a745a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wire-lang/wire/releases/download/v0.8.0/wire-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5bff6a28e39c93f699bfb2ca943a584dbb1968ab9e91157721a4fb5ff055c816"
    end
    on_intel do
      url "https://github.com/wire-lang/wire/releases/download/v0.8.0/wire-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b27860dd708d0bff637c63e38d6f93cade66f61b734249c222056e9bbed9cbc9"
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
