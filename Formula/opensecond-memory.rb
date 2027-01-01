class OpensecondMemory < Formula
  desc "One memory for all your AI apps. Tell one once, and the others know it"
  homepage "https://github.com/opensecond/memory"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.3/opensecond-memory-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "fbe7529f4f5c68f7990970f2fb39ab46fe8a76bc84d62ff0236efcb71ac30e54"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.3/opensecond-memory-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "c84dab39a842602c502a609f49e36e2e4c1536d9cc8527d546b1f1d3809c5411"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opensecond/memory/releases/download/v0.2.3/opensecond-memory-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfcdf421a1efa90341b713f4516cd0257341639b2996e3ae7342d6f941c8f777"
    end

    on_intel do
      url "https://github.com/opensecond/memory/releases/download/v0.2.3/opensecond-memory-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7d90d85fe10deab0540cef91522da9c07e80b5be8c4ca2d0d624e4c7c3a4cbf"
    end
  end

  def install
    bin.install "opensecond-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
