# Written by scripts/packages in Aetherfield/hb-cli; changes here are overwritten.
class Hb < Formula
  desc "LINUX DO red packets in the terminal: lafish, Unsnow, LDC and a few games"
  homepage "https://github.com/Aetherfield/hb-cli"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.3/hb_0.2.3_darwin_arm64.tar.gz"
      sha256 "9fd141c255b9d79a79463f67eebd538ecff845a9d9e43cec19bc1d9434e64978"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.3/hb_0.2.3_darwin_amd64.tar.gz"
      sha256 "9af0b711461020b28698e86f6caaa931a30f174b76c3b057b7c7404ab74e956f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.3/hb_0.2.3_linux_arm64.tar.gz"
      sha256 "10083528ca57a9abb501cd8d157cbf14af0726dd127370c6781b3317c5cff1dc"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.3/hb_0.2.3_linux_amd64.tar.gz"
      sha256 "12fc7bd9ee9e95708e49f9553a5bd967a8fcd23e11eb0599fb0ebc081e1d6260"
    end
  end

  def install
    bin.install "hb"
    pkgshare.install "docs", "internal" # the third-party notices and licences
    generate_completions_from_executable(bin/"hb", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    ENV["HB_HOME"] = testpath/"hb"
    assert_match "hb version #{version}+", shell_output("#{bin}/hb --version")
  end
end
