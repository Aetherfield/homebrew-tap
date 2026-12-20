# Written by scripts/packages in Aetherfield/hb-cli; changes here are overwritten.
class Hb < Formula
  desc "LINUX DO red packets in the terminal: lafish, Unsnow, LDC and a few games"
  homepage "https://github.com/Aetherfield/hb-cli"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.5/hb_0.2.5_darwin_arm64.tar.gz"
      sha256 "b75fad3331b11973eadb94fe229f92923695c5bdb6bc16942b3b59e86d89b1f1"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.5/hb_0.2.5_darwin_amd64.tar.gz"
      sha256 "83fc64c925e088a77220c744c00af80d8cc46fe42378c463d18bb211cb4259e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.5/hb_0.2.5_linux_arm64.tar.gz"
      sha256 "925a6dce905b9f1bc0645041bbaee1c907f193c0a4667b2c48fb43cb8e0e5d07"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.5/hb_0.2.5_linux_amd64.tar.gz"
      sha256 "2c08375b776738c1b1c132ceda477c51a420f5d2158d04dfe241956cfe0e0682"
    end
  end

  def install
    bin.install "hb"
    pkgshare.install "docs", "internal" # the third-party notices and licences
    generate_completions_from_executable(bin/"hb", "completion")
  end

  test do
    ENV["HB_HOME"] = testpath/"hb"
    assert_match "hb version #{version}+", shell_output("#{bin}/hb --version")
  end
end
