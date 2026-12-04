class McpProxy < Formula
  desc "Tower-native MCP gateway for aggregating backends with auth, resilience, and observability"
  homepage "https://github.com/joshrotenberg/mcp-proxy"
  version "0.10.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/mcp-proxy/releases/download/v0.10.1/mcp-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "93c3fe90375ef07eab239939b510aba0ccef745be206c4460b8c786d723dd0bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/mcp-proxy/releases/download/v0.10.1/mcp-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "d068af9dfd3bd9ad95f26a898722f5db080ac493217bc3b35d7e736452c6ee64"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/mcp-proxy/releases/download/v0.10.1/mcp-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c8bfd87283a2df64c3abb581361225395ce34feea21649f2bf46b1b73b29903c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/mcp-proxy/releases/download/v0.10.1/mcp-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "319d113a4493f7385d70bc99980e6947447ba52eb6baf44ee22b9110efdb5c42"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "mcp-proxy"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mcp-proxy"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mcp-proxy"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mcp-proxy"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
