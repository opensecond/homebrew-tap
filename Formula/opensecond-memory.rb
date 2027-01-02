class OpensecondMemory < Formula
  desc "One memory for all your AI apps. Tell one once, and the others know it"
  homepage "https://github.com/opensecond/memory"
  version "0.2.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.4/opensecond-memory-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "ac271f95b8f5143a3b22fe6947c5566a3f2b90b518a6002b02bb59994f0ce789"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.4/opensecond-memory-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "a726b9fa3c73a0a693c16cfd9b346fa9ce61f2e8d9c6aa38a890a0c86e98ef56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.4/opensecond-memory-v0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e03a5da7375ef8f7d1d913f6bd23101a8a3b0f4df18b1811b65d65af23f60561"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.4/opensecond-memory-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d362d2e1da61c80eed2f50fd6c7b44f9f839f5fd8587c391a861efb23d240465"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
