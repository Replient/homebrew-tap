# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.17 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.17/knwlge-enterprise-1.2.17-darwin-arm64.tar.gz"
      sha256 "593f4ce5243525f632559e7ead024b365b3819944a2ef175c08117ce4f2853aa"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.17/knwlge-enterprise-1.2.17-darwin-x64.tar.gz"
      sha256 "fb0f868cdc0cec5c5fda55fae15a98ec779923279e75bb3ef8f5155ada55a8bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.17/knwlge-enterprise-1.2.17-linux-arm64.tar.gz"
      sha256 "3558fa22a12547d51cb320c2f575a6d15ce01249c4968c6b2eeebd045b13c925"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.17/knwlge-enterprise-1.2.17-linux-x64.tar.gz"
      sha256 "17eeecd7ed69af6df3b68b5eba59f684c48366c5858aabf2e7b00308221420af"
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
