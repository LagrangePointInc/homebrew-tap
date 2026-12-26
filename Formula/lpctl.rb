class Lpctl < Formula
  desc "Command-line tool for Lagrange Point's tenant platform"
  homepage "https://github.com/LagrangePointInc/homebrew-tap"
  version "0.2.0"
  on_macos do
    on_arm do
      url "https://downloads.lagrangepoint.cloud/lpctl-releases/v0.2.0/lpctl_v0.2.0_darwin_arm64"
      sha256 "c8bca0a5d8656acdb1c37154ef366738a64bebb2902aee4c048ce9dcac8610aa"
    end
    on_intel do
      url "https://downloads.lagrangepoint.cloud/lpctl-releases/v0.2.0/lpctl_v0.2.0_darwin_amd64"
      sha256 "e147b328e85f6773e88654744193cfa9440fb239830e425b89a0e47f8b442db2"
    end
  end
  on_linux do
    on_arm do
      url "https://downloads.lagrangepoint.cloud/lpctl-releases/v0.2.0/lpctl_v0.2.0_linux_arm64"
      sha256 "808a3e4eeac8fd11e35254212fa5c20d58a6ab2dc17f7e370db4aa6c7bc42414"
    end
    on_intel do
      url "https://downloads.lagrangepoint.cloud/lpctl-releases/v0.2.0/lpctl_v0.2.0_linux_amd64"
      sha256 "d6f1d13adfe8333515ad60d6031c9e16b0b2239d0b5146b733f8ccf49670fd08"
    end
  end

  def install
    bin.install Dir["lpctl_v*"].first => "lpctl"
  end

  test do
    assert_match "lpctl v0.2.0", shell_output("#{bin}/lpctl --version")
  end
end
