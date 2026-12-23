class Doorgoose < Formula
  desc "Doorgoose command line tool"
  homepage "https://doorgoose.com"
  version "0.9.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.2/doorgoose_0.9.2_darwin_arm64.tar.gz"
      sha256 "388cdda682e6eb7c9955df53c7328dd5729431e08f622a2b27e0f245e78c9aaa"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.2/doorgoose_0.9.2_darwin_amd64.tar.gz"
      sha256 "7928d6ce45c83aad9e4a5abace80d36f14563365b7ae801ddb54b51291f50deb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.2/doorgoose_0.9.2_linux_arm64.tar.gz"
      sha256 "52a6a85b9e19d747e0000a8152a830fe8a74b8390f0d92cc7bc14a5a2e731e02"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.2/doorgoose_0.9.2_linux_amd64.tar.gz"
      sha256 "0868d6e5c4b8695916edc2fcf8b4141bb935cb1e8826627cc9fba1fff6b0e9c0"
    end
  end

  def install
    bin.install "doorgoose"
  end

  def caveats
    "Before your first scan, get the scanners with: doorgoose setup"
  end

  test do
    assert_match "0.9.2", shell_output("#{bin}/doorgoose version")
  end
end
