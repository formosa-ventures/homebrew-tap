# Homebrew formula for the arneb CLI. Rendered from
# packaging/homebrew/arneb.rb.in by scripts/homebrew-formula.sh on each
# release (see .github/workflows/cli.yml); do not edit the rendered copy.
class Arneb < Formula
  desc "Distributed SQL query engine for federated queries (a Trino alternative)"
  homepage "https://arneb.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.5/arneb-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "0e06a8367502a718d4ae980efc0cc61df573573ef16e69a6443806d16c51532e"
    end
    on_intel do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.5/arneb-v0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "c60a69ddcb2d40b8b34511ee909b96abc36ac7fe855912655ff6c0321919ef19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.5/arneb-v0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4905dd363778c2abb4a301719d605e0a0f067c29b6dcfd8c2dc30f1c083673f0"
    end
    on_intel do
      url "https://github.com/formosa-ventures/arneb/releases/download/v0.3.5/arneb-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d94e5fc34a2e9f43e1a776a16a9c5fd8b1982ffd05097587e9625060af33162"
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
