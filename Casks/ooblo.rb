cask "ooblo" do
  version "0.1.0"
  sha256 "58cfdd90d0720cbf7a256081b7f5279fb71488fbe2ed5d6a92fda9033dedd50e"

  url "https://github.com/ddupg/ooblo/releases/download/v0.1.0/Ooblo-0.1.0-macos.zip"
  name "Ooblo"
  desc "Native menu bar inbox for GitHub notifications"
  homepage "https://github.com/ddupg/ooblo"

  depends_on macos: :sonoma

  app "Ooblo.app"
end
