class HuemuxDesktop < Formula
  desc "Screen-synced lights for Philips Hue, in a desktop window"
  homepage "https://github.com/zamber/huemux"
  url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-desktop-darwin-arm64",
      using: :nounzip
  sha256 "01c1a5045a7d429c666ef034d035b42ea59a3e2054f7fa6787e1334499ac1a35"
  version "0.0.5-alpha.13"
  license "GPL-3.0-or-later"

  # The release ships one raw binary per OS/arch. Assets are replaced by
  # scripts/bump.sh on every new release; the `using: :nounzip` keeps brew
  # from treating the binary as an archive.

  on_macos do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-desktop-darwin-amd64",
          using: :nounzip
      sha256 "040241a5d0df0701a198ea0aabc85e2600ac0ebf632dfcc81644047882f87a32"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-desktop-linux-amd64",
          using: :nounzip
      sha256 "af47a69a46450a8736372efb79058541f0810d9e117e320e11c82deefcc59c6b"
    end
    on_arm do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-desktop-linux-arm64",
          using: :nounzip
      sha256 "bdcbbc62ec2d235a62fcad0e85fc913b9cd2c2f161765d03d2b02d3d6172e1ae"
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
