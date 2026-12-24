class Doorgoose < Formula
  desc "Doorgoose command line tool"
  homepage "https://doorgoose.com"
  version "0.9.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.3/doorgoose_0.9.3_darwin_arm64.tar.gz"
      sha256 "09a43596b4bc981fbc50d081c2e897a7c4c302de2e9145e7bd9cd00374532b3d"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.3/doorgoose_0.9.3_darwin_amd64.tar.gz"
      sha256 "7489e20a088b643a577aa83d7dbc56c5bbdd3aa6248a8de7fc5916a6e2af99ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.3/doorgoose_0.9.3_linux_arm64.tar.gz"
      sha256 "826d931d92863212a3c47e37468c298e6a232a4a871886446bb76c8ad366c347"
    else
      url "https://github.com/doorgoose/doorgoose-sdk/releases/download/v0.9.3/doorgoose_0.9.3_linux_amd64.tar.gz"
      sha256 "8cdadae17d29cb1358a135b30818241d91ac73d40a1d9746953da69d12926bed"
    end
  end

  def install
    bin.install "doorgoose"
  end

  def caveats
    "Before your first scan, get the scanners with: doorgoose setup"
  end

  test do
    assert_match "0.9.3", shell_output("#{bin}/doorgoose version")
  end
end
