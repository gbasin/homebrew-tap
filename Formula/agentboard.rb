# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.48.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.48.3/agentboard-darwin-arm64.tar.gz"
      sha256 "442c1aa53b044896b47ceeaa5701fd43753e3eff199cfc736fe6993e4ade9b9f"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.48.3/agentboard-darwin-x64.tar.gz"
      sha256 "89972323b1e466c2bb67ef582b1defcea25fa5cac19d2115df3591a390e742d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.48.3/agentboard-linux-arm64.tar.gz"
      sha256 "6e26ca5366d096fca2349bacaebff1e954283a0decd24ab9da8211d855d67a14"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.48.3/agentboard-linux-x64.tar.gz"
      sha256 "f06d636aa088c8f042a4c6bbf40b293f3963659bdc845b55a2a704d85de70474"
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
