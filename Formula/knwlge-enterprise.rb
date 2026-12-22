# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.8 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.8/knwlge-enterprise-1.2.8-darwin-arm64.tar.gz"
      sha256 "1d8dd17f7e610bceb7a61ea85aad76475bbd86f208e45fa967ac54284d541e8e"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.8/knwlge-enterprise-1.2.8-darwin-x64.tar.gz"
      sha256 "69163d96e0b01628b9b5ea79fa3edb610d9aa12bf7f419d0e20cc043cd8b6114"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.8/knwlge-enterprise-1.2.8-linux-arm64.tar.gz"
      sha256 "5b048110285525b620aed40dc7d0fc98c8ddeb3aec096543adfc1511e66a77aa"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.8/knwlge-enterprise-1.2.8-linux-x64.tar.gz"
      sha256 "48b311d26bfc76b2ff8bc0304b32f5c0bc15bd1723d2c78eb27cf7af8f5b1710"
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
