# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.50.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.50.0/agentboard-darwin-arm64.tar.gz"
      sha256 "87dc1237abc45cd79c7ce3daf14a9f0d1dccc2eb5e23f692f5da342967754d23"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.50.0/agentboard-darwin-x64.tar.gz"
      sha256 "19132aa8111322f1d49bd6bbb69c9fc3fdd85996274ebc39a3a2b64c0a76c20b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.50.0/agentboard-linux-arm64.tar.gz"
      sha256 "0f7b8215338e5da62e946bd57add137eb552fa218f91185d468e088d4e33edab"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.50.0/agentboard-linux-x64.tar.gz"
      sha256 "8eeb169470c297b38691bf636166f5be03d17dc5b411268d9ea6204c82e670da"
    end
  end

  depends_on "tmux"

  def install
    libexec.install "bin/agentboard" => "agentboard"
    chmod 0755, libexec/"agentboard"
    (libexec/"dist").install "dist/client"

    (bin/"agentboard").write <<~SHELL
      #!/bin/bash
      export AGENTBOARD_STATIC_DIR="#{libexec}/dist/client"
      exec "#{libexec}/agentboard" "\$@"
    SHELL
    (bin/"agentboard").chmod 0755
  end

  test do
    assert_predicate bin/"agentboard", :executable?
  end
end
