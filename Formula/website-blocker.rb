class WebsiteBlocker < Formula
  desc "Boot-time macOS website blocker that is deliberately hard to turn off"
  homepage "https://github.com/candemirtas004/website-blocker"
  url "https://github.com/candemirtas004/website-blocker/releases/download/v0.2.0/blocker-macos-universal.tar.gz"
  sha256 "b9e8fbfdf3f87351b0fbd8fb34f59ca0bfacc7493e9954f53dc5cb8d29be09ce"

  depends_on :macos

  def install
    bin.install "blocker"
  end

  def caveats
    <<~EOS
      To pick a language and start the blocking service at boot, run:
        sudo blocker install

      After every `brew upgrade website-blocker`, run it again so the service
      uses the new version. `brew uninstall` does not stop blocking; use
      `blocker uninstall` for that.
    EOS
  end

  test do
    assert_equal "blocker #{version}", shell_output("#{bin}/blocker --version").strip
  end
end
