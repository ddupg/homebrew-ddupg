# frozen_string_literal: true

require "rubygems/version"

tag = ARGV.fetch(0)
abort "Expected vMAJOR.MINOR.PATCH" unless tag.match?(/\Av\d+\.\d+\.\d+\z/)

version = tag.delete_prefix("v")
asset = "Rummio-#{version}-macos-arm64.dmg"
checksum = STDIN.read.chomp[/\A([0-9a-f]{64})  #{Regexp.escape(asset)}\z/, 1]
abort "Expected a single SHA-256 entry for #{asset}" unless checksum

path = "Casks/rummio.rb"
if File.exist?(path)
  current = File.read(path)
  previous = current[/^  version "(\d+\.\d+\.\d+)"$/, 1]
  abort "Missing Cask version" unless previous
  abort "Refusing to downgrade Rummio" if Gem::Version.new(version) < Gem::Version.new(previous)
  if previous == version && current[/^  sha256 "([0-9a-f]{64})"$/, 1] != checksum
    abort "Checksum changed for published Rummio #{version}"
  end
end

File.write(path, <<~CASK)
  cask "rummio" do
    version "#{version}"
    sha256 "#{checksum}"

    url "https://github.com/ddupg/rummio/releases/download/v\#{version}/Rummio-\#{version}-macos-arm64.dmg"
    name "Rummio"
    desc "Desktop browser for cloud storage and data lakes"
    homepage "https://github.com/ddupg/rummio"

    depends_on arch: :arm64

    app "Rummio.app"
  end
CASK
