class Sakabar < Formula
  desc "Follow and drive your Herdr coding agents from a browser or your phone (the Rust gateway)"
  homepage "https://github.com/yuji-luigi/homebrew-sakabar"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.4.0/sakabar-darwin-arm64.tar.gz"
    sha256 "5a17d013941b8e766f4d529538ceb011f1eefe1c275ef8612cf434e0f9c26229"
  else
    url "https://github.com/yuji-luigi/homebrew-sakabar/releases/download/v0.4.0/sakabar-darwin-x86_64.tar.gz"
    sha256 "6d563c4aa5cb31283ac63eea4969ac8df57bff8302df232fae0bea18db613bd8"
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
      data. Keep it with:
        brew install yuji-luigi/sakabar/sakabar-ts && sakabar-ts up
      Both gateways can run side by side.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sakabar --version").strip
  end
end
