class Doorgoose < Formula
  desc "Doorgoose command line tool"
  homepage "https://doorgoose.com"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.1/doorgoose_0.9.1_darwin_arm64.tar.gz"
      sha256 "d3d76ccb5666e89e1588fdd695dbc6880c3c23bf83e97a4f40025da11f3e37d2"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.1/doorgoose_0.9.1_darwin_amd64.tar.gz"
      sha256 "22cf8230229247d0856d47daa02a733eb5ed1b03a37a102d032a358a80abd97f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.1/doorgoose_0.9.1_linux_arm64.tar.gz"
      sha256 "a05a3d285391a906691a6720327f2b09654c2340fcf1c576888a427e17f1f4e5"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.1/doorgoose_0.9.1_linux_amd64.tar.gz"
      sha256 "3a5b77bced7ab10a18ab6a75c4e9153c3942ff182b464851b0fcfd0eff223392"
    end
  end

  def install
    bin.install "doorgoose"
  end

  def caveats
    "Before your first scan, get the scanners with: doorgoose setup"
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/doorgoose version")
  end
end
