cask "ooblo" do
  version "0.1.4"
  sha256 "63bd7433208e310728c5cefae16a8318fb7807938b1f2b81aa59b1d2b64b9ad9"

  url "https://github.com/ddupg/ooblo/releases/download/v0.1.4/Ooblo-0.1.4-macos.zip"
  name "Ooblo"
  desc "Native menu bar inbox for GitHub notifications"
  homepage "https://github.com/ddupg/ooblo"

  depends_on macos: :sonoma

  app "Ooblo.app"
end
