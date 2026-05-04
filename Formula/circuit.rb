class Circuit < Formula
  desc "Plant intent, get relevant work back"
  homepage "https://github.com/mmadhugiri/circuit-dist"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.2/circuit-darwin-arm64"
      sha256 "42ef662bb86d66add2cd79750c42809918958eb5751a866f20b2a1947e9f0c5a"
    else
      url "https://github.com/mmadhugiri/circuit-dist/releases/download/v0.1.2/circuit-darwin-amd64"
      sha256 "fe44b344482f0b96a092df6031ddeadc9610f43f70fbfd1a454d369474daa504"
    end
  end

  def install
    bin.install stable.url.split("/").last => "circuit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/circuit version")
  end
end
