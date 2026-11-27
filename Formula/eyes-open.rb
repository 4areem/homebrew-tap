class EyesOpen < Formula
  desc "Keep a MacBook awake and online with the lid closed"
  homepage "https://github.com/4areem/eyes-open"
  url "https://github.com/4areem/eyes-open/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "80d250217c2c2528f12d0b1877a00343522faa23a33b391deced6421e8b2ee36"
  license "MIT"

  depends_on :macos

  def install
    # Builds the two Swift helpers (lid-dim, WiFiScan.app) next to the script's
    # install, where bin/eyes-open looks for them (../libexec/eyes-open).
    system "./build.sh", libexec/"eyes-open"
    bin.install "bin/eyes-open"
  end

  def caveats
    <<~EOS
      Optional setup:
        eyes-open --setup             phone hotspot to fall back to when offline
        eyes-open --wifi-permission   lets it see nearby Wi-Fi names
        eyes-open --sudo-fast         Touch ID instead of your password for sudo
      Then just run: eyes-open
    EOS
  end

  test do
    assert_match "keep a MacBook awake", shell_output("#{bin}/eyes-open --help")
  end
end
