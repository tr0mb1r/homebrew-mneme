class Mneme < Formula
  desc "MCP-native persistent memory tool for AI agents"
  homepage "https://github.com/tr0mb1r/mneme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tr0mb1r/mneme/releases/download/v1.7.0/mneme-1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ae94f6173921160ef569cf775b99f5bcef91cf16b59d609964309e2f20ed1fcc"
    end
    on_intel do
      url "https://github.com/tr0mb1r/mneme/releases/download/v1.7.0/mneme-1.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "dbafa2e1bd4ade7d4b563c9da1050c34594c9a630fb51e6f3f00b2068a7641f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tr0mb1r/mneme/releases/download/v1.7.0/mneme-1.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "059ca95db148f28097ed7597d451d738397f18d50fc104138f564d53c8c7bb25"
    end
    on_intel do
      url "https://github.com/tr0mb1r/mneme/releases/download/v1.7.0/mneme-1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "255a8d256d2e0253202c49e943bb578e9295c36d94e19d3b5b657dddc79730f9"
    end
  end

  def install
    bin.install "mneme"
  end

  test do
    assert_match "mneme #{version}", shell_output("#{bin}/mneme --version")
  end
end
