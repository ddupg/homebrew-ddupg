cask "rummio" do
  version "0.1.0"
  sha256 "4da2d3062ca664afe27fa2fbaf5457d8aa95f63870159b7b677be7a36f03c8c7"

  url "https://github.com/ddupg/rummio/releases/download/v#{version}/Rummio-#{version}-macos-arm64.dmg"
  name "Rummio"
  desc "Desktop browser for cloud storage and data lakes"
  homepage "https://github.com/ddupg/rummio"

  depends_on arch: :arm64

  app "Rummio.app"
end
