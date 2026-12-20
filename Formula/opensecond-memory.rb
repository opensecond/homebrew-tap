class OpensecondMemory < Formula
  desc "Standalone local-first AI agent memory and MCP server"
  homepage "https://github.com/opensecond/memory"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.1.0/opensecond-memory-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "363c3a67da272c997829abd2d0fa6987f95bd6d61b6eb6afe9f85340040203e0"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.1.0/opensecond-memory-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a4bb869e494796dff87927fb640ae3e14b693bb27a0db76391fcf9cb23b538a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.1.0/opensecond-memory-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bce49c26cb51eac03a06a5cdfcf1e689a657ad4de441dcaab86e1d45ec6197b"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.1.0/opensecond-memory-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72658e1efe3fc3a1c009140ad94f655b057fddec42c4c33b6185a90cbb0d6ca4"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
