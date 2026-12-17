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
      sha256 "b1ff7fb2a2238008f79e7aa33671806701b34b62d111367ac3604c71459bbb47"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-darwin-x64.tar.gz"
      sha256 "d67ee1ba1f87d7392504de1ca112e65f6f98a6cfd9b62f6cc90ee2bf59612816"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-linux-arm64.tar.gz"
      sha256 "46466c576251221df2196be6facd715a86114ee3de6b2308806f2a012ca4e251"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.5/agentboard-linux-x64.tar.gz"
      sha256 "5a53ffd1f1528f4061b1f799b6d23945562adc3e95256f3dd53a4280ed256f88"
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
