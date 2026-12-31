# Homebrew formula template for the Knwlge Enterprise Server.
#
# scripts/release/render-formula.mjs substitutes 1.2.16 and the four __SHA256_*__
# placeholders from a release's checksums.txt; the release workflow commits the result to
# Formula/knwlge-enterprise.rb on `main` of Replient/homebrew-tap. Do not edit the published
# formula by hand; change this template and cut a release.
class KnwlgeEnterprise < Formula
  desc "Source-backed context server for AI coding assistants, run on your own machine"
  homepage "https://knwlge.com"
  version "1.2.16"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.16/knwlge-enterprise-1.2.16-darwin-arm64.tar.gz"
      sha256 "13001680c9075d392ee3f02523e8b4676036ac4c68550f2b0d0fdfb05e0233a6"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.16/knwlge-enterprise-1.2.16-darwin-x64.tar.gz"
      sha256 "977ca647e742291c9b22d9bf418e41fb42011cdd0de59f1c774b34c1bc50078c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.16/knwlge-enterprise-1.2.16-linux-arm64.tar.gz"
      sha256 "4c7068469d64656a8d0cbb66b2d59937ef45a316277da569b662ca6e912c89ed"
    end
    on_intel do
      url "https://github.com/Replient/knwlge-releases/releases/download/enterprise-v1.2.16/knwlge-enterprise-1.2.16-linux-x64.tar.gz"
      sha256 "ed31180e5d76096fc4e8e367805a286868fb902af5d5f2b9f711c3a407f597a8"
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
