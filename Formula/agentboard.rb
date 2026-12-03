# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.1/agentboard-darwin-arm64.tar.gz"
      sha256 "f4704f3f1c7256a35874fece7bad8b575314e7ed666286bbc2044ee6298dd5c0"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.1/agentboard-darwin-x64.tar.gz"
      sha256 "0e987def34dda92036fbd7d4bed6bfe8fce5a2da0a4b9dbcea411a1677917ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.1/agentboard-linux-arm64.tar.gz"
      sha256 "960ab6a2eeef5c2074f866a8da5bce007d2d1064fec9628a6eb0d44354d431ea"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.1/agentboard-linux-x64.tar.gz"
      sha256 "e1841f28c33fc4b8224689909747348031d1ee174d4882100f9edb8f668effb2"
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
