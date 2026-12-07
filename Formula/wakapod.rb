class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.20"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.20/wakapod-0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "ff31d7559e595509e46b92ef144138ae97cdcdcf1d2102ce671743c417f984f1"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.20/wakapod-0.1.20-x86_64-apple-darwin.tar.gz"
      sha256 "82b3065b97336556b38051d7c05df9698ddf07c17c10bd127d313218b27a4642"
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
