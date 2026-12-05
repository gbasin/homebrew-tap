# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.2/agentboard-darwin-arm64.tar.gz"
      sha256 "6dfb4c4433df88648dc757e084c2a3f47765961c0b933e11cceb6b3180889f2c"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.2/agentboard-darwin-x64.tar.gz"
      sha256 "4542541d8a399f8e070cda37874be8232f793615198c3ab31dafe6e8c1732a51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.2/agentboard-linux-arm64.tar.gz"
      sha256 "4f768b7617602d8956a816e9e5f7c5a0967c307608616815187a222871ab87d3"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.2/agentboard-linux-x64.tar.gz"
      sha256 "3d3a596f2f7f158084c8d8cd1569889ffeba78578b7a5268b2784ec836aa9b14"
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
