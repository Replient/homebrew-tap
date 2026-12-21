# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.6 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.6/knwlge-enterprise-1.2.6-darwin-arm64.tar.gz"
      sha256 "a06cfe76f4aaf62ebb9f17a0f457d72a516dd36a6498c13c3cbb2fb430fdce91"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.6/knwlge-enterprise-1.2.6-darwin-x64.tar.gz"
      sha256 "80e41a318cf71847c7a488237426874adbe4c949d37d550fb9285cc1c626ee73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.6/knwlge-enterprise-1.2.6-linux-arm64.tar.gz"
      sha256 "c00df877e6a94f606c4045626e2de27e2ce7e1c8e99a3d8875cff12e6602e616"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.6/knwlge-enterprise-1.2.6-linux-x64.tar.gz"
      sha256 "a20b8b0c03ba85c00d8d4d963848248332f3456ae22b31473faea19a28fc3a4b"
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
