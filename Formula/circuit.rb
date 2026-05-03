class Circuit < Formula
  desc "Plant intent, get relevant work back"
  homepage "https://github.com/mmadhugiri/circuit-dist"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.0/circuit-darwin-arm64"
      sha256 "6b32107a0f0df8a03dba3fe27b5c94dbb56e7b2dc3041aa245b834d6734155e3"
    else
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.0/circuit-darwin-amd64"
      sha256 "6c0c03251d80910771a685b9d7737afbe6132b00ca601c519756f39c551491a3"
    end
  end

  def install
    bin.install stable.url.split("/").last => "circuit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/circuit version")
  end
end
