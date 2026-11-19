class Telemaco < Formula
  desc "Headless browser engine in Rust, a drop-in replacement for headless Chrome"
  homepage "https://github.com/AlbertoBarrago/telemaco"
  url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-aarch64-macos.tar.gz"
  sha256 "46e310185454888e6da8f91a98b6ce0e93f9142f51d58864541fb6b8579a5ab7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-aarch64-macos.tar.gz"
      sha256 "46e310185454888e6da8f91a98b6ce0e93f9142f51d58864541fb6b8579a5ab7"
    end
    on_intel do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-x86_64-macos.tar.gz"
      sha256 "fdeb89e1575be26ee3bd5f6b7a4b27fb158670f7c8b5285fa9f3dd680d7a82e3"
    end
  end

  def install
    bin.install "telemaco"
    bin.install "telemaco-worker"
  end

  test do
    assert_match "telemaco", shell_output("#{bin}/telemaco --help")
  end
end
