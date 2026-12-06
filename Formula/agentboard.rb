# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.3/agentboard-darwin-arm64.tar.gz"
      sha256 "4c6e4331d9f990b0215398ed57753077071ccafe6f2e8bc83cf0313f1b232ab7"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.3/agentboard-darwin-x64.tar.gz"
      sha256 "fb7078835c777817fd85e86ac0766e5a966861f47416e877816393381f0d09a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.3/agentboard-linux-arm64.tar.gz"
      sha256 "7d3a0da16c605dbf73b5270f9d07f3f0dd6775e06df6ebb5f423c3e19090e0d5"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.3/agentboard-linux-x64.tar.gz"
      sha256 "14a99b4231664ab79d5ddf26b1e8920b150b2991918f5fc4241d4e90106647cd"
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
