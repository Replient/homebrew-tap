# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.5 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.5/knwlge-enterprise-1.2.5-darwin-arm64.tar.gz"
      sha256 "7dda8523eb82a2baec31da747ef58400b57a73f0d7e21fda9dceed974f651417"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.5/knwlge-enterprise-1.2.5-darwin-x64.tar.gz"
      sha256 "98b23a45a4ba0617b7c5e9d08857c4aca0ba12cfce6e5637929911c79e850eca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.5/knwlge-enterprise-1.2.5-linux-arm64.tar.gz"
      sha256 "8fd20db8a8c3accb88553da5633f3c14f070759e3a967bd155b880290a3fc9f5"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.5/knwlge-enterprise-1.2.5-linux-x64.tar.gz"
      sha256 "8bec38f8e8ebbfab50e76a668d6833418560772b5a2dc4d47468a9caf9a41cce"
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
