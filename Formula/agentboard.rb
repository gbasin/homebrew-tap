# typed: strict
# frozen_string_literal: true

# Formula for agentboard - Web GUI for tmux optimized for AI agent TUIs
class Agentboard < Formula
  desc "Web GUI for tmux optimized for AI agent TUIs"
  homepage "https://github.com/gbasin/agentboard"
  version "0.49.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-darwin-arm64.tar.gz"
      sha256 "d008f745e5b9baf0ae1c95e3412674d2d262e5f7888c81de47f232fd61cfa998"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-darwin-x64.tar.gz"
      sha256 "66b45cf4d1b5350e0cf0d88c7692a204a1f98f60ab952af5f12bff9be91a7398"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-linux-arm64.tar.gz"
      sha256 "20545f38a0706336848fddd7f03c4c38c9dd1f95f70839cc4d3790d6f38d89c3"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-linux-x64.tar.gz"
      sha256 "f681e6a4479484f9685c7b1774753f0ae86e8fbb6c922ba356a441bbae2d7f69"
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
