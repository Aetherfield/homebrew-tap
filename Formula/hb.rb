# Written by scripts/packages in Aetherfield/hb-cli; changes here are overwritten.
class Hb < Formula
  desc "LINUX DO red packets in the terminal: lafish, Unsnow, LDC and a few games"
  homepage "https://github.com/Aetherfield/hb-cli"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.6/hb_0.2.6_darwin_arm64.tar.gz"
      sha256 "0545386a36294dca48bb019a1b486f4f7030e4f50655827872decfafd8a7e6a3"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.6/hb_0.2.6_darwin_amd64.tar.gz"
      sha256 "e99df352e8414defaed27d90d70d86aa2f08df791c2636773044c7dbcb0ff9a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.6/hb_0.2.6_linux_arm64.tar.gz"
      sha256 "a2c72952df253e44ef5e85a9388a9e5ca546c75597f41666d5857e098ebf92f9"
    end
    on_intel do
      url "https://github.com/Aetherfield/hb-cli/releases/download/v0.2.6/hb_0.2.6_linux_amd64.tar.gz"
      sha256 "c539762c0a90ec49a1259ac347923a73c0d9032da661e3a72467d71b2c2a8ee6"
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
