class Telemaco < Formula
  desc "Headless browser engine in Rust, a drop-in replacement for headless Chrome"
  homepage "https://github.com/AlbertoBarrago/telemaco"
  url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-aarch64-macos.tar.gz"
  sha256 "7b2015fbcfbbdfcf323c6e9673369006a4bbc6e14958be50ee53210e609f9d22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-aarch64-macos.tar.gz"
      sha256 "7b2015fbcfbbdfcf323c6e9673369006a4bbc6e14958be50ee53210e609f9d22"
    end
    on_intel do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-x86_64-macos.tar.gz"
      sha256 "8a47c06a572870b659ce80e0305baf2ec805f2e5b7f4cb081ad3e824494cabe5"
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
