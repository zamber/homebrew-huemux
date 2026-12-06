class Huemux < Formula
  desc "Screen-synced lights for Philips Hue — plain server"
  homepage "https://github.com/zamber/huemux"
  url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-darwin-arm64",
      using: :nounzip
  sha256 "072a8c05592153ced3aacb02320b91be96c6e19433237919473305e36acac5ce"
  version "0.0.5-alpha.9"
  license "GPL-3.0-or-later"

  # The release ships one raw binary per OS/arch. Assets are replaced by
  # scripts/bump.sh on every new release; the `using: :nounzip` keeps brew
  # from treating the binary as an archive.

  on_macos do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-darwin-amd64",
          using: :nounzip
      sha256 "de756b0d5744e3e17fa8946593b0ebee1be6fefc02dbb7b1849e3997316bfdb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-linux-amd64",
          using: :nounzip
      sha256 "201e3cafbf07aee8e5c35aa76a9240621814aed49db9bbc6db03fa207d04138e"
    end
    on_arm do
      url "https://github.com/zamber/huemux/releases/download/v0.0.5-alpha.9/huemux-linux-arm64",
          using: :nounzip
      sha256 "44fef9c76af8bd722a9fe5362f81d424a1ac548b7ec4c9c9cebcc5fbd1f7538d"
    end
  end

  def install
    bin.install Dir["huemux-*"].first => "huemux"
  end

  test do
    assert_match "huemux", shell_output("#{bin}/huemux --help 2>&1")
  end
end
