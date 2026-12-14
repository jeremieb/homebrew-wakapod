class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.23/wakapod-0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "45e223d1064fcf90f9df8ece468a1b6a1fb402e4f255d41d68c9e59e6f955109"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.23/wakapod-0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "99ec3c73dae53b4ba451ad3cacf7b4bcdf2cb837423b75da1a49396a862e75e6"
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
