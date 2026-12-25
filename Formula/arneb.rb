# Homebrew formula for the arneb CLI. Rendered from
# packaging/homebrew/arneb.rb.in by scripts/homebrew-formula.sh on each
# release (see .github/workflows/cli.yml); do not edit the rendered copy.
class Arneb < Formula
  desc "Distributed SQL query engine for federated queries (a Trino alternative)"
  homepage "https://arneb.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.6/arneb-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "ec9b0ab212734d63def48fb8eed3567478bb26cb772f0f0a74aa4f9bcb558b62"
    end
    on_intel do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.6/arneb-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "b35a092a977911bf9c6813bb3e194ed3c9ac98d34ba459d5c2e9f736342c888e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.6/arneb-v0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "538bcfb275eabf50325325f71e20f82c798f3793ed06ecfe098ad5431cba82da"
    end
    on_intel do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.6/arneb-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f99871b4eafbb03fb7827472a372496006ecaa2eca73317d1af3af370c1ffabc"
    end
  end

  def install
    bin.install "arneb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arneb --version")
    assert_match "42", shell_output("#{bin}/arneb sql -c 'SELECT 40 + 2'")
  end
end
