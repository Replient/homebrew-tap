# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.4 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.4/knwlge-enterprise-1.2.4-darwin-arm64.tar.gz"
      sha256 "ac21774cd74e594acfdbe833ffb9d2813f9033c57f03ad4f07772cfaaba25fba"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.4/knwlge-enterprise-1.2.4-darwin-x64.tar.gz"
      sha256 "80884c38c0b75793f706a885dcb92d41bbf75c46a395056bb3e20ee99362f229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.4/knwlge-enterprise-1.2.4-linux-arm64.tar.gz"
      sha256 "867c3f1ddbcd2b4aaa3699948301158019f6585559a747dd76cad66a0659f18a"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.4/knwlge-enterprise-1.2.4-linux-x64.tar.gz"
      sha256 "edd8f8046180200bd87bbb77c94214f4d6c839e9d0cf6f5d494d647ae34119a8"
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
