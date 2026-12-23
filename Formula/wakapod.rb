class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.24"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.24/wakapod-0.1.24-aarch64-apple-darwin.tar.gz"
      sha256 "16666cd5ade8fcd178795332acea17e32f2888f353e7fddd4719d230d322d5e2"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.24/wakapod-0.1.24-x86_64-apple-darwin.tar.gz"
      sha256 "a843600534be3231efbfe34cd21262b45400b800034fa38857bfd54e47644119"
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
