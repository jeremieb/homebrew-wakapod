class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.25/wakapod-0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "f82993b875c15f39bb8ec8b8a83a0d5e5d7e3cef624019e01180e006667cc0c9"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.25/wakapod-0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "844cbc6604b04157610ec69f9c76c4c255b4dc523a80f89f79821204ed1dbe0c"
    end
  end

  def install
    bin.install "wakapod"
    doc.install "NOTICE"
  end

  def caveats
    <<~EOS
      For Opus playback, install the optional fallback player:
        brew install mpv
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wakapod --version")
  end
end
