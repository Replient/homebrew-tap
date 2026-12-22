# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.7 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.7/knwlge-enterprise-1.2.7-darwin-arm64.tar.gz"
      sha256 "9fabe684d014913753790e39fbccb73a7292550793250b9cef1abcc073a21b24"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.7/knwlge-enterprise-1.2.7-darwin-x64.tar.gz"
      sha256 "f1ba878d182709484a3c233a652035ff2442505f11d8f9b32fa5bbd6fb662280"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.7/knwlge-enterprise-1.2.7-linux-arm64.tar.gz"
      sha256 "560f065020f1a4292166665243d95c42954e18c13577b2ef6fbbefbbbab241d1"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.7/knwlge-enterprise-1.2.7-linux-x64.tar.gz"
      sha256 "e5a2406689c51da50f5c1f63ff690198d533a7e38c81ca41b4a93246d823a549"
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
