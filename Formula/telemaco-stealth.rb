class TelemacoStealth < Formula
  desc "Headless browser engine in Rust with stealth anti-fingerprinting"
  homepage "https://github.com/AlbertoBarrago/telemaco"
  url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-aarch64-macos-stealth.tar.gz"
  sha256 "d1bf76e5776b61196b64e8f23fce6cf6cd804d13868518259e3ad398f4d5e34e"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-aarch64-macos-stealth.tar.gz"
      sha256 "d1bf76e5776b61196b64e8f23fce6cf6cd804d13868518259e3ad398f4d5e34e"
    end
    on_intel do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.2.6/telemaco-x86_64-macos-stealth.tar.gz"
      sha256 "8138891c8cf532c4b7626774d4f6e84eba3e04ca66f5e9f1f6df797d728e09d2"
    end
  end

  def install
    bin.install "telemaco" => "telemaco-stealth"
    bin.install "telemaco-worker" => "telemaco-worker-stealth"
  end

  test do
    assert_match "telemaco", shell_output("#{bin}/telemaco-stealth --help")
  end
end
