# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.13 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.13/knwlge-enterprise-1.2.13-darwin-arm64.tar.gz"
      sha256 "162505a1e672bce20325ed0117f616962c780a4488f4127e06e1fbbfe847819f"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.13/knwlge-enterprise-1.2.13-darwin-x64.tar.gz"
      sha256 "68d994096c4be24fc4c2da1e92fa8cdaea70eeca8c0d3f1834a2221013644ce6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.13/knwlge-enterprise-1.2.13-linux-arm64.tar.gz"
      sha256 "29c07af922c0c223ad756dcb604408c4ad8b73cd106f25952ae1be7f8a61810f"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.13/knwlge-enterprise-1.2.13-linux-x64.tar.gz"
      sha256 "202a195ae8069263ae2a9040ada3d45e401f54f506cccd8879a5ee5afc8c5da4"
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
