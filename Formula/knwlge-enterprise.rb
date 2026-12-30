# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.15 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.15"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.15/knwlge-enterprise-1.2.15-darwin-arm64.tar.gz"
      sha256 "e7c2fd0998218307593e5e583ebfd3e28d57ae1e8bc6066230d52e25674f0af0"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.15/knwlge-enterprise-1.2.15-darwin-x64.tar.gz"
      sha256 "b3d9e56ba96bfc2a0e222ee140ba4e77a43b76b246533225466dad3883642ef3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.15/knwlge-enterprise-1.2.15-linux-arm64.tar.gz"
      sha256 "f192694d61b6405838dbc646859984fbacb50c8d840de785f031eb754ae10d60"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.15/knwlge-enterprise-1.2.15-linux-x64.tar.gz"
      sha256 "872098f8cebf037624c44f71087afdb8d6ac8b126b35692ba685e35f21eab248"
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
