# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.12 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.12/knwlge-enterprise-1.2.12-darwin-arm64.tar.gz"
      sha256 "81080ce6da815adf6d698b753210947faacfd649fa27833bd7aa3972659bdeeb"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.12/knwlge-enterprise-1.2.12-darwin-x64.tar.gz"
      sha256 "f92e7624372eb0f6dc39e3fb1971f5ad04fd504403592182ce9624de58c12f23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.12/knwlge-enterprise-1.2.12-linux-arm64.tar.gz"
      sha256 "8391b5f5ebb83ab81f99f3cb6b009dd88b5fbfb53c80866b79f98a43e3a4f746"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.12/knwlge-enterprise-1.2.12-linux-x64.tar.gz"
      sha256 "83fc8177687d2267f8139e0c04e7f00ed45db6378524888c8a91dacbbd617f72"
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
