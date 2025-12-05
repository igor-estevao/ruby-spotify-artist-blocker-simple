require_relative "../settings"
require_relative "../lib/csv_loader"
require_relative "../lib/artist"

file = File.join(SETTINGS[:blacklist_path], "allowed_artists.csv")

print "URL do artista: "
url = gets.strip

print "Nome (opcional): "
name = gets.strip
name = name.empty? ? url.split("/").last : name

artists = CsvLoader.load_artists(file)
artists << Artist.new(name, url)

CsvLoader.write_artists(file, artists)

puts "Adicionado ao allowed!"