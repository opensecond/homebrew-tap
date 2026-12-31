class OpensecondMemory < Formula
  desc "Standalone local-first AI agent memory and MCP server"
  homepage "https://github.com/opensecond/memory"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.1/opensecond-memory-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "78020e63133cd2c75fbf0f1f884be9addbc203dc9770d628719fb25ea38450cf"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.1/opensecond-memory-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "1eccaa7caeb0f216050854b24ed55f26e5db2592329f5b09db9dcc4b89a73cfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.1/opensecond-memory-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9454ca82f64d59abb97c5806ebad2bfe4568e084683cae1f3ab0549c1a3c551"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.1/opensecond-memory-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a8c32b5dc1224fe2aae932662dae493113ecde17c09d3e4f89aa55cbdbd380c"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
