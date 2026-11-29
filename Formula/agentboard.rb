# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.0/agentboard-darwin-arm64.tar.gz"
      sha256 "787bc30cb2fcf3f050c2c0f7ef9e2ee69c88cbc0c983fbc70df469e05dcd5b4e"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.0/agentboard-darwin-x64.tar.gz"
      sha256 "8900683d64e899b64e3ff73a802a0d34e17f370ee16d6c9a402a6a52fc75602c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.0/agentboard-linux-arm64.tar.gz"
      sha256 "31fca6b5c6731073b2fa52469bad7f2fcd7f8bde20c9dd67b031024f4aecea78"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.0/agentboard-linux-x64.tar.gz"
      sha256 "44bebe70090db0e4b2ef1b376aecfe5c1b04370ae5ed03a14ebcd7508c688847"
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
