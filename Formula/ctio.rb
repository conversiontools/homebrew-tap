class Ctio < Formula
  desc "Composable CLI for the Conversion Tools API"
  homepage "https://github.com/conversiontools/ctio"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.2/ctio-darwin-arm64"
      sha256 "f386fbd6d4dd6eaf42c1ba8a13e0eb2b233eaf66b5c8fb5c86f59822b09bf25c"
    end
    on_intel do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.2/ctio-darwin-x64"
      sha256 "ec9fd594870d0b1e8b6d8ba726cbeb9e0c344ceeec268de0e462065bbd13dc1d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/conversiontools/ctio/releases/download/v0.9.2/ctio-linux-x64"
      sha256 "86c17b2fa44b70d9184e325777c6a10ba914ca818ec2aa3fe649861447ad4a76"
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
