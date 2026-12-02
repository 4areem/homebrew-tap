class EyesOpen < Formula
  desc "Keep a MacBook awake and online with the lid closed"
  homepage "https://github.com/4areem/eyes-open"
  url "https://github.com/4areem/eyes-open/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "2d5f9a56cf1ff9d3e56f67d7e1ec0962d4761d2d54918d18579522032e319b1c"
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
        eyes-open --low-power         Low Power Mode while the lid is shut
        eyes-open --unlocked          screen stays unlocked 24/7 (default: idle lock)
      Then just run: eyes-open
      Update later with: brew update && brew upgrade 4areem/tap/eyes-open
    EOS
  end

  test do
    assert_match "keep a MacBook awake", shell_output("#{bin}/eyes-open --help")
  end
end
