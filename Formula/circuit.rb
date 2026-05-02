class Circuit < Formula
  desc "Plant intent, get relevant work back"
  homepage "https://github.com/mmadhugiri/circuit-dist"
  version "0.0.0"
  license "MIT"

  # Placeholder — updated automatically by the release workflow on each tag push.
  # Do not edit manually.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.0.0/circuit-darwin-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.0.0/circuit-darwin-amd64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install stable.url.split("/").last => "circuit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/circuit version")
  end
end
