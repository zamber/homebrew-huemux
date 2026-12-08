class Huemux < Formula
  desc "Screen-synced lights for Philips Hue — plain server"
  homepage "https://github.com/zamber/huemux"
  url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-darwin-arm64",
      using: :nounzip
  sha256 "db35426079df889809172bfb17f84fbb16a9847d200d7a703b7fe00ad4eab2f5"
  version "0.0.5-alpha.13"
  license "GPL-3.0-or-later"

  # The release ships one raw binary per OS/arch. Assets are replaced by
  # scripts/bump.sh on every new release; the `using: :nounzip` keeps brew
  # from treating the binary as an archive.

  on_macos do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-darwin-amd64",
          using: :nounzip
      sha256 "dc3208b24ec1d46ccf059f751dd941b6283d9716ce8a9efec38b58a65d5514fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-linux-amd64",
          using: :nounzip
      sha256 "dd1791d124df95edf826070ad5a6859950b4bde737c36fee84766bfc6c0ca6ee"
    end
    on_arm do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.13/huemux-linux-arm64",
          using: :nounzip
      sha256 "5b2692ed8c0b8d0b04be3bb65d6bb960a86fb481f5b71c4661bbb77ce5aaed26"
    end
  end

  def install
    bin.install Dir["huemux-*"].first => "huemux"
  end

  test do
    assert_match "huemux", shell_output("#{bin}/huemux --help 2>&1")
  end
end
