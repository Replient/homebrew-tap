# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.9 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.9/knwlge-enterprise-1.2.9-darwin-arm64.tar.gz"
      sha256 "6877c35de428e94ec9c6a9bedb95c0718a4eaab8839c8e203b950e1d1107d91e"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.9/knwlge-enterprise-1.2.9-darwin-x64.tar.gz"
      sha256 "61b112459e1ccf7d4e0d4d690a6e0bc14773600645bbdcfc58c9a5e8b22a5252"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.9/knwlge-enterprise-1.2.9-linux-arm64.tar.gz"
      sha256 "3c6f1d9d1229620d04b3e1bd277be28c11e97a10c158e0b8a9c82caa4ed5f0fa"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.9/knwlge-enterprise-1.2.9-linux-x64.tar.gz"
      sha256 "9d9140244325ef86a0c5e7d3e88fbc169b2655fc0ea67a4fe60f0eb9a75330e4"
    end
  end

  def install
    # The tarball is self-contained: bin/knwlge-enterprise (launcher), libexec/node (Node.js)
    # and libexec/app (the application with its production dependencies). Keep it whole under
    # libexec and expose the launcher, which finds its own directory.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/knwlge-enterprise"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/knwlge-enterprise --version").strip
    assert_match "Usage: knwlge-enterprise", shell_output("#{bin}/knwlge-enterprise --help")
  end
end
