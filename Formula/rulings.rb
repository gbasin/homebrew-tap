# typed: strict
# frozen_string_literal: true

# Formula for rulings - Git-backed immutable decision ledger with local hybrid search and MCP server
class Rulings < Formula
  desc "Git-backed immutable decision ledger with local hybrid search and MCP server"
  homepage "https://github.com/gbasin/rulings"
  url "https://github.com/gbasin/rulings/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8f2b656295f0b794b4654085225744a816ac177f6633d1a4725d1843ef1581c3"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rulings --version").strip
    system bin/"rulings", "init", testpath/"decisions"
    assert_predicate testpath/"decisions/rulings", :directory?
  end
end
