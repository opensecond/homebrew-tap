class OpensecondMemory < Formula
  desc "Standalone local-first AI agent memory and MCP server"
  homepage "https://github.com/opensecond/memory"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.2/opensecond-memory-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "f5eb007199a3bcf8a4f763b37e71aeb7c52fda9a23ce39c9c7f521e0b02272e1"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.2/opensecond-memory-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "f6207316bf6d47a6521324c7ab4b012f151ffb28f5fdca771b836ec0e89dee8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.2/opensecond-memory-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16f74153f7313840f3f1b0928532a055b11f03becd64af948a42b14d0f9628c0"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.2/opensecond-memory-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "777815b3be4423da706fb6e0a43d17669705622d5cbdf7ab6769053b688ebaec"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
