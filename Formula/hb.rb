# Written by scripts/packages in Aetherfield/hb-cli; changes here are overwritten.
class Hb < Formula
  desc "LINUX DO red packets in the terminal: lafish, Unsnow, LDC and a few games"
  homepage "https://github.com/Aetherfield/hb-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.3.0/hb_0.3.0_darwin_arm64.tar.gz"
      sha256 "fecfad665676b1c6938dd832b0a8982ade7db6770bb4a3b5fbfe4026712a4066"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.3.0/hb_0.3.0_darwin_amd64.tar.gz"
      sha256 "c57087eec0c5714ef6f4e6e1cd88117288b58a151dc0a32794c50ad2d129e9f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.3.0/hb_0.3.0_linux_arm64.tar.gz"
      sha256 "4f5aff8b2efdc2c195a868d783bc78cfb1011dc35305f6a545b97951a6a220d2"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.3.0/hb_0.3.0_linux_amd64.tar.gz"
      sha256 "49ccd4b20338917acc8719c32162f3dd4f38d9dd59c441d1986c6ada95ab30e5"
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
