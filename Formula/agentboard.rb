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
      sha256 "6b7c032b915bf10740ff2b3551ee2cb84a0c727eccd75f6aeff6e8d1f36d7da5"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-darwin-x64.tar.gz"
      sha256 "612841a02ff297c7aeb210ca586e6eb9b045297bb4b4c3fd01dbd5b4c0b4120a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-linux-arm64.tar.gz"
      sha256 "82a415ca8db7c619a5c77987bb61fc9c188a8012deb10d09020ead7492fbf038"
    end
    on_intel do
      url "https://github.com/gbasin/agentboard/releases/download/v0.49.6/agentboard-linux-x64.tar.gz"
      sha256 "16e75b3b0211018c3499741260b5e07523dcbbd147a2f2ec9a92615cd8a860be"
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
