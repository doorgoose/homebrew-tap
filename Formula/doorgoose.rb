class Doorgoose < Formula
  desc "Apache-2.0 local AppSec scanner, MCP server, Safe-Install guard, and workstation daemon"
  homepage "https://doorgoose.com"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.0/doorgoose_0.9.0_darwin_arm64.tar.gz"
      sha256 "6e2f46055ff820754f62e532caaab63d5f5330abe9edae218b6b6770b6058c39"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.0/doorgoose_0.9.0_darwin_amd64.tar.gz"
      sha256 "a81c56cee4bddf0e1fc72d75bc9e1cbf174916876ac51b4ea8816c993319ec45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.0/doorgoose_0.9.0_linux_arm64.tar.gz"
      sha256 "69926aed513cf89c7a074459e5a34018807e8d3a1e588eff7b01bab14df2e707"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.0/doorgoose_0.9.0_linux_amd64.tar.gz"
      sha256 "47004ed54879d5994b6163fbb4d51509a416c9f6a7b0406a83b30323882fbb57"
    end
  end

  def install
    bin.install "doorgoose"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/doorgoose version")
  end
end
