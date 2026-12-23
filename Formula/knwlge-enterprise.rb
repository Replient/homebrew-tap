# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.11 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.11/knwlge-enterprise-1.2.11-darwin-arm64.tar.gz"
      sha256 "2d34fffb24df7c010fd4b922a9599e302a75e9f193e1068b83dec03d242cfa99"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.11/knwlge-enterprise-1.2.11-darwin-x64.tar.gz"
      sha256 "e9962e04dd47fb605789b74834be63852b36d9d936fd1f76257397c71058c2e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.11/knwlge-enterprise-1.2.11-linux-arm64.tar.gz"
      sha256 "5be9978cc8d00ae71825807f0dbb6a0225858b399e3cae53303948ea9783884a"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.11/knwlge-enterprise-1.2.11-linux-x64.tar.gz"
      sha256 "3e8b8926db62c58fe13c70f67b52f98939d078af2a070ee373b5a5fed418065b"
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
