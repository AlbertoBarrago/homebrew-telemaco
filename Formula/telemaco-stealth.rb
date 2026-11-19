class TelemacoStealth < Formula
  desc "Headless browser engine in Rust with stealth anti-fingerprinting"
  homepage "https://github.com/AlbertoBarrago/telemaco"
  url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-aarch64-macos-stealth.tar.gz"
  sha256 "89938dec51dad5e44fe40772b78baa3a85676536733bcacfdea0c6df492c1db5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-aarch64-macos-stealth.tar.gz"
      sha256 "89938dec51dad5e44fe40772b78baa3a85676536733bcacfdea0c6df492c1db5"
    end
    on_intel do
      url "https://github.com/AlbertoBarrago/telemaco/releases/download/v0.3.0/telemaco-x86_64-macos-stealth.tar.gz"
      sha256 "a11876733a202957ad3f35718e62a91f75c4fd8adeb4ae0dc830ab8505cfdc3a"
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
