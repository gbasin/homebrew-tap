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
      sha256 "55e4f2617909e608e299c152781efeaeefe1e9cfbbb36e2d7159f442c3843cf4"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-darwin-x64.tar.gz"
      sha256 "41fbf2f7fade97a62df9374397ad9abab1f6ec825bb486713a89560131506f16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-linux-arm64.tar.gz"
      sha256 "5d80abd088f598f1dca3b2dd53515a14b72fd7b181fc4c872a04cdabe8b626cc"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.4/agentboard-linux-x64.tar.gz"
      sha256 "0d5ab845111012095f37923a754c6b4627a28af61d4441dea829f3ff3ed8c019"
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
