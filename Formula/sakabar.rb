class Sakabar < Formula
  desc "Follow and drive your Herdr coding agents from a browser or your phone (the Rust gateway)"
  homepage "https://github.com/yuji-luigi/homebrew-sakabar"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.5.0/sakabar-darwin-arm64.tar.gz"
    sha256 "e7fd74c07b6f67f5307dff53d4872fdcd16de79bc8af75f438f6ce3bbeab3c2e"
  else
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.5.0/sakabar-darwin-x86_64.tar.gz"
    sha256 "8d9121acbcbe83d8922e24805645eab5cb692be38e6dce846da47012e51d195e"
  end

  def install
    libexec.install "sakabar", "web"
    bin.install_symlink libexec/"sakabar"
  end

  def caveats
    <<~EOS
      sakabar is the Rust gateway. Start it now and at every login (the LaunchAgent dev.sakabar.rust on
      http://127.0.0.1:4000/, data in ~/.sakabar-rust):
        sakabar up
      Then pair a browser or your phone:
        sakabar pair

      After brew upgrade sakabar, run sakabar up again so the service runs the new version.
      Before brew uninstall sakabar, remove the service:
        sakabar down

      Upgrading from sakabar 0.3.1 or earlier? That was the TS gateway, now sakabar-ts. Its service
      (dev.sakabar.gateway, port 4112, data in ~/.sakabar) stops serving: this binary never runs on its port or
      data. Keep it with (its last version; it gets no new ones):
        brew install yuji-luigi/sakabar/sakabar-ts && sakabar-ts up
      Both gateways can run side by side.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sakabar --version").strip
  end
end
