# Written by scripts/packages in Aetherfield/hb-cli; changes here are overwritten.
class Hb < Formula
  desc "LINUX DO red packets in the terminal: lafish, Unsnow, LDC and a few games"
  homepage "https://github.com/Aetherfield/hb-cli"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.4/hb_0.2.4_darwin_arm64.tar.gz"
      sha256 "2a0f9cacb1abff50bb029d4cd74e98b35c8cd26567cd742528effa25cd8a30a7"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.4/hb_0.2.4_darwin_amd64.tar.gz"
      sha256 "c85057b9fba9ebceb425ecb1fb8af04395e9351acd87541eab5726212bad2190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.4/hb_0.2.4_linux_arm64.tar.gz"
      sha256 "80a263742d54c26bf5a8d7286df76068dfb1c67251b87c24f9244eef4455f1ab"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.4/hb_0.2.4_linux_amd64.tar.gz"
      sha256 "31d33b3910e9ab8e474b1b276d2b22273ea5a043b906fe6e61a014741b0b793f"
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
