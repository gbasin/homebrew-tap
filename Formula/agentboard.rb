# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-darwin-arm64.tar.gz"
      sha256 "84126c21bef5ec14b1322fd167a2faa2ccaf5a0ec3b61dff32c7aaf3242f3709"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-darwin-x64.tar.gz"
      sha256 "b57ebe9dd9bff34b260a87a7c67cc5a34be4c500ef9fd797b36fa9bbfb80bf7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-linux-arm64.tar.gz"
      sha256 "ec96c5f7ea879b62814b85171b0124ff933ace8d9305629eaa011b411d0fdc80"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-linux-x64.tar.gz"
      sha256 "6ff8a5a236d87240c48910433309fb4321dec941b20c9e4f0c91087ba16723c7"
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
