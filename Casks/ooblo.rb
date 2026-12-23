cask "ooblo" do
  version "0.1.2"
  sha256 "c2a742b9878eba17a7f2528246e4d1cc8a6ff73713cd4d7e1c587f2a1a112cf3"

  url "https://github.com/ddupg/ooblo/releases/download/v0.1.2/Ooblo-0.1.2-macos.zip"
  name "Ooblo"
  desc "Native menu bar inbox for GitHub notifications"
  homepage "https://github.com/ddupg/ooblo"

  depends_on macos: :sonoma

  app "Ooblo.app"
end
