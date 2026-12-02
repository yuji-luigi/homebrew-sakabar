class SakabarTs < Formula
  desc "Follow and drive your Herdr coding agents from a browser or your phone (the TS gateway)"
  homepage "https://github.com/yuji-luigi/homebrew-sakabar"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.4.0/sakabar-ts-darwin-arm64.tar.gz"
    sha256 "22f3a7afc92569793a2aee1b4b55ee1261c37969a62b4e732d9cf294b4bbeafe"
  else
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.4.0/sakabar-ts-darwin-x86_64.tar.gz"
    sha256 "568c1fc36fd014462ba11a815cea9df1c3df817fe06c64b7335977ac2ca89881"
  end

  def install
    libexec.install "sakabar-ts"
    bin.install_symlink libexec/"sakabar-ts"
  end

  def caveats
    <<~EOS
      sakabar-ts is the TS gateway. Start it now and at every login (the LaunchAgent dev.sakabar.gateway on
      http://127.0.0.1:4112/, data in ~/.sakabar):
        sakabar-ts up
      Then pair a browser or your phone:
        sakabar-ts pair

      After brew upgrade sakabar-ts, run sakabar-ts up again so the service runs the new version.
      Before brew uninstall sakabar-ts, remove the service:
        sakabar-ts down

      Coming from sakabar 0.3.1 or earlier: sakabar-ts up moves your service to this binary and keeps its
      port, settings, devices and data.
    EOS
  end

  test do
    assert_match "sakabar gateway #{version}, web #{version} (binary", shell_output("#{bin}/sakabar-ts --version")
  end
end
