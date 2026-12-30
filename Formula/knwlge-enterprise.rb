# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.14 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.14/knwlge-enterprise-1.2.14-darwin-arm64.tar.gz"
      sha256 "e1eab3ee0f56f8f5bfc58bc9810f7623fcf0bdb2429b9bd37932cebc6b4ccecc"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.14/knwlge-enterprise-1.2.14-darwin-x64.tar.gz"
      sha256 "3ac09c9a3fcbed18a6819bd96fd1ed5ea47720f5b3e9a64e9077ede290a922e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.14/knwlge-enterprise-1.2.14-linux-arm64.tar.gz"
      sha256 "b5ac937fccb7d335c995dc52af69a66ad8f71c650189420e2ec816ee6749dd49"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.14/knwlge-enterprise-1.2.14-linux-x64.tar.gz"
      sha256 "21a0d195ff5d9781d12464ce5b9a020e5409805f89c5667992cb77b81d6f816f"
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
