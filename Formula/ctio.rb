class Ctio < Formula
  desc "Composable CLI for the Conversion Tools API"
  homepage "https://github.com/conversiontools/ctio"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.3/ctio-darwin-arm64"
      sha256 "ebef2d2f985b7420707115b5c6db681b4b120e5daa81bd90b072777e94218d95"
    end
    on_intel do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.3/ctio-darwin-x64"
      sha256 "ac7d87b4e6c8e6e819453594c1724f6f323268f1ae77c0a2424c8842af5a42eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.3/ctio-linux-x64"
      sha256 "850a603061eef1c1ef5785777b61ee6a3d7ba3f2aafa48a08a6e267b86e3b883"
    end
  end

  def install
    binary = Dir["ctio-*"].first
    chmod 0755, binary
    bin.install binary => "ctio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctio --version")
  end
end
