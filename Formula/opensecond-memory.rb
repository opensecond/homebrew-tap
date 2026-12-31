class OpensecondMemory < Formula
  desc "Standalone local-first AI agent memory and MCP server"
  homepage "https://github.com/opensecond/memory"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.0/opensecond-memory-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e60a7fa18645d8953ec8653a5543d80fdd0348196f24dab3afc879bfcb742617"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.0/opensecond-memory-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba12765a8e61384507f00a5bb2d31cc6b0bb90ed323a6b2cee21a78e66289dca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.0/opensecond-memory-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10115cc4cfb53439b58e20bcaa2197d4a35c61861e1d3385cd88d5d2f77417a4"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.0/opensecond-memory-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d9dea1b412ab1ae8b3da14b8e26344f01b3174ca2e9f2b3b391c14155163f05"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
