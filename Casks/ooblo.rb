cask "ooblo" do
  version "0.1.1"
  sha256 "0c15982c2de4066d987c67d3894fffeecbac13691ece14736e8153a65c5a1ec6"

  url "https://github.com/ddupg/ooblo/releases/download/v0.1.1/Ooblo-0.1.1-macos.zip"
  name "Ooblo"
  desc "Native menu bar inbox for GitHub notifications"
  homepage "https://github.com/ddupg/ooblo"

  depends_on macos: :sonoma

  app "Ooblo.app"
end
