# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.3 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.3/knwlge-enterprise-1.2.3-darwin-arm64.tar.gz"
      sha256 "5ba0d584a05accdb17e2f4ce1037270a7239c837010cf04e5339c8a040ea356f"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.3/knwlge-enterprise-1.2.3-darwin-x64.tar.gz"
      sha256 "072c5e93cfac2eb81be43baad7506955e055c1d477f6b210a99c9a0b6a5808d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.3/knwlge-enterprise-1.2.3-linux-arm64.tar.gz"
      sha256 "8da32b1ce9c2c36ee4658e5f2b00b85a0f1f746228b7ece4bb5c39da03899f80"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.3/knwlge-enterprise-1.2.3-linux-x64.tar.gz"
      sha256 "7efd199d29f70cb13f7a842da57e91de9f2946d5356c9a803fd31e53beb4d70b"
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
