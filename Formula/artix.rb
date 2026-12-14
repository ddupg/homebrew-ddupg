class Artix < Formula
  desc "Developer workspace disk cleanup TUI with Git/worktree awareness"
  homepage "https://github.com/ddupg/artix"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ddupg/artix/releases/download/v0.3.4/artix-x86_64-apple-darwin.tar.gz"
      sha256 "fc72fd95ee5babf240475d55ae255d594b208246b5df4077c136215b878b2019"
    end
    on_arm do
      url "https://github.com/ddupg/artix/releases/download/v0.3.4/artix-aarch64-apple-darwin.tar.gz"
      sha256 "6acff8c063ebe223ea11d610ca9f34aeb46d40bddc8a214fe10f6b270f9c8075"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ddupg/artix/releases/download/v0.3.4/artix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b409d61296b7bb3bdd815a21dfc0c8c9d59509bb25fa9359f7e76863373674e0"
    end
  end

  def install
    bin.install "artix"
  end

  test do
    assert_match "developer workspace cleanup TUI", shell_output("#{bin}/artix --help")
  end
end
