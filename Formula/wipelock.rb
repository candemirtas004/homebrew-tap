class Wipelock < Formula
  desc "Lock keyboard and trackpad and black out the screen while cleaning your Mac"
  homepage "https://github.com/candemirtas004/wipelock"
  url "https://github.com/candemirtas004/wipelock/releases/download/v0.1.0/wipelock-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "0b1cddc6665ee2988ef2c9d6c313e016b1ee34adfae0738d7cb25bbe5adc7ef4"

  depends_on :macos

  def install
    bin.install "wipelock"
  end

  def caveats
    <<~EOS
      wipelock needs Accessibility permission for your terminal app.
      Run `wipelock -t 30` once; it opens the right System Settings page.
    EOS
  end

  test do
    assert_equal "wipelock #{version}", shell_output("#{bin}/wipelock --version").strip
  end
end
