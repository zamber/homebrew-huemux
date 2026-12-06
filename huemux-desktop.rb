class HuemuxDesktop < Formula
  desc "Screen-synced lights for Philips Hue, in a desktop window"
  homepage "https://github.com/zamber/huemux"
  url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-desktop-darwin-arm64",
      using: :nounzip
  sha256 "8f496ab511566fb53921cbc0cd7f7740bdca93cfa25c03923740998f7d1aaad4"
  version "0.0.5-alpha.9"
  license "GPL-3.0-or-later"

  # The release ships one raw binary per OS/arch. Assets are replaced by
  # scripts/bump.sh on every new release; the `using: :nounzip` keeps brew
  # from treating the binary as an archive.

  on_macos do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-desktop-darwin-amd64",
          using: :nounzip
      sha256 "2f6959b1fa056b5409148ab12a5baf5a2722e2fdcf3d7c6aea02e998d76d2ef4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-desktop-linux-amd64",
          using: :nounzip
      sha256 "fb953ced356d21d499659b9aedf7c021c132b772cd870d68d1d24c24f9ec141c"
    end
    on_arm do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-desktop-linux-arm64",
          using: :nounzip
      sha256 "433a29173b84b75cca7c24ac2ab1a38f4270d6e45b9547184b3cb760a829260b"
    end
  end

  def install
    bin.install Dir["huemux-desktop-*"].first => "huemux-desktop"
  end

  def caveats
    <<~EOS
      First launch downloads Electron (~150MB) into your OS cache directory
      (needs internet access once, cached after that).
    EOS
  end

  test do
    assert_match "huemux-desktop", shell_output("#{bin}/huemux-desktop --help 2>&1")
  end
end
