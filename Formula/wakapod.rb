class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.19"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.19/wakapod-0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "4c9303bb766e47be2f908a2253d07e35a5c3fa18ecd26af196dc6a4635c93e69"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.19/wakapod-0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "767c106c35ca9ff31c60d60f31cc869eacb460490db3623e498d5f8bd3e0febe"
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
