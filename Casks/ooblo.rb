cask "ooblo" do
  version "0.1.3"
  sha256 "ad1ac0a0b8990368836b168995132d0251c67e965b935d90f89bdb321c8ed68f"

  url "https://github.com/ddupg/ooblo/releases/download/v0.1.3/Ooblo-0.1.3-macos.zip"
  name "Ooblo"
  desc "Native menu bar inbox for GitHub notifications"
  homepage "https://github.com/ddupg/ooblo"

  depends_on macos: :sonoma

  app "Ooblo.app"
end
