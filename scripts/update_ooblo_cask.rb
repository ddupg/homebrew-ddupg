# frozen_string_literal: true

require "fileutils"
require "rubygems/version"

tag = ARGV.fetch(0)
abort "Expected vMAJOR.MINOR.PATCH" unless tag.match?(/\Av\d+\.\d+\.\d+\z/)

version = tag.delete_prefix("v")
asset = "Ooblo-#{version}-macos.zip"
checksum = STDIN.read.chomp[/\A([0-9a-f]{64})  #{Regexp.escape(asset)}\z/, 1]
abort "Expected a single SHA-256 entry for #{asset}" unless checksum

path = "Casks/ooblo.rb"
if File.exist?(path)
  current = File.read(path)
  previous = current[/^  version "(\d+\.\d+\.\d+)"$/, 1]
  abort "Missing Cask version" unless previous
  if Gem::Version.new(version) < Gem::Version.new(previous)
    abort "Refusing to downgrade Ooblo from #{previous} to #{version}"
  end
  if previous == version && current[/^  sha256 "([0-9a-f]{64})"$/, 1] != checksum
    abort "Checksum changed for published Ooblo #{version}"
  end
end

FileUtils.mkdir_p("Casks")
File.write(path, <<~CASK)
  cask "ooblo" do
    version "#{version}"
    sha256 "#{checksum}"

    url "https://github.com/ddupg/ooblo/releases/download/#{tag}/#{asset}"
    name "Ooblo"
    desc "Native menu bar inbox for GitHub notifications"
    homepage "https://github.com/ddupg/ooblo"

    depends_on macos: :sonoma

    app "Ooblo.app"
  end
CASK
