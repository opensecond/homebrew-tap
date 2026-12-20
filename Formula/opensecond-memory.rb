class OpensecondMemory < Formula
  desc "Standalone local-first AI agent memory and MCP server"
  homepage "https://github.com/opensecond/memory"
  url "https://github.com/opensecond/memory/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3312dd5db94b3e108bd8e1320aa6df1320c0c2ec36d2a36cffe1c80ba3a048f4"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opensecond-memory --version")
  end
end
