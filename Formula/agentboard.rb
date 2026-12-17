# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-darwin-arm64.tar.gz"
      sha256 "03a738b09ebc90df8e391abaae2282ea75944bae9fceaf64da78ecb6bad76dfb"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-darwin-x64.tar.gz"
      sha256 "2d056dada798bb8e45415e400b489534def3b1f7a392f13390f428d0f93c2763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-linux-arm64.tar.gz"
      sha256 "3b3a94d3d03651978a825dcc16f9b73f552d93ed4ce21f718e4f53bd6fbb560c"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-linux-x64.tar.gz"
      sha256 "2007bf46dbedbd43a7f163e618e4833e7e912c7c2cc68347db314b7b9a14e146"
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
