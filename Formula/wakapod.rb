class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.22/wakapod-0.1.22-aarch64-apple-darwin.tar.gz"
      sha256 "9e886b2954a1e852bba68266953a1ff5884611947e2ef390d200d07290b9af7e"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.22/wakapod-0.1.22-x86_64-apple-darwin.tar.gz"
      sha256 "2954d3635382fe12eddf6de2cb3086222a2292ba7109085759882bcb26a481af"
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
