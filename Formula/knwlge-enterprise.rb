# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.10 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.10/knwlge-enterprise-1.2.10-darwin-arm64.tar.gz"
      sha256 "7c022c8c2d729d8b35869fe9035f62dc88c23579806f439730abc1175805f4b7"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.10/knwlge-enterprise-1.2.10-darwin-x64.tar.gz"
      sha256 "b72f4e13b2f610801b486925073d4f3d13fdb84d6df5370ad60e034f273cb867"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.10/knwlge-enterprise-1.2.10-linux-arm64.tar.gz"
      sha256 "c3749506b5ef6f8622911caa859616e0da3459fa68e3692219d2ba8e78a12d6a"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.10/knwlge-enterprise-1.2.10-linux-x64.tar.gz"
      sha256 "b8ccedcf6424fd56f0f98ff4d05d393c0c31303b74fc3187c42b5a24c68fc6db"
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
