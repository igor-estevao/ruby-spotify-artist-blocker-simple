require "csv"
require_relative "artist"

module CsvLoader
  def self.load_artists(file)
    return [] unless File.exist?(file)

    CSV.read(file, headers: true).map do |row|
      Artist.new(row["username"], row["href"])
    end
  end

  def self.write_artists(file, artists)
    CSV.open(file, "w") do |csv|
      csv << ["username", "href"]
      artists.each { |a| csv << [a.name, a.url] }
    end
  end
end