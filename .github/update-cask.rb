require "digest"
require "json"
require "open-uri"

release = JSON.parse($stdin.read)
tag = release.fetch("tag_name")
abort "Unexpected release tag: #{tag}" unless tag.match?(/\Av\d+\.\d+\.\d+\z/)
version = tag.delete_prefix("v")

path = "Casks/solomd.rb"
cask = File.read(path)
current = cask[/^  version "([\d.]+)"$/, 1] or abort "Missing cask version"
exit if Gem::Version.new(version) <= Gem::Version.new(current)

filename = "SoloMD_#{version}_universal.dmg"
asset = release.fetch("assets").find { |item| item["name"] == filename }
abort "Missing #{filename}" unless asset

url = "https://github.com/zhitongblog/solomd/releases/download/#{tag}/#{filename}"
sha = URI.open(url) { |file| Digest::SHA256.hexdigest(file.read) }
abort "Checksum mismatch for #{filename}" unless asset.fetch("digest") == "sha256:#{sha}"

cask.sub!(%Q(  version "#{current}"), %Q(  version "#{version}"))
cask.sub!(/^  sha256 "[a-f0-9]{64}"$/, %Q(  sha256 "#{sha}")) or abort "Missing cask checksum"
File.write(path, cask)
