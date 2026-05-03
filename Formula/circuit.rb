class Circuit < Formula
  desc "Plant intent, get relevant work back"
  homepage "https://github.com/mmadhugiri/circuit-dist"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.1/circuit-darwin-arm64"
      sha256 "608bccaaa9c96bb3e84b1dee5a163ba0f1f3606cc32850c8ba3a60fb1393d68f"
    else
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.1/circuit-darwin-amd64"
      sha256 "7957796263cdda55e6504db8ef241f5b727002d793c172c159b2ce8989f758ce"
    end
  end

  def install
    bin.install stable.url.split("/").last => "circuit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/circuit version")
  end
end
