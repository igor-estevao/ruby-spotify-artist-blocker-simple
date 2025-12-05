require_relative "csv_loader"
require_relative "artist"

class ListCompiler
  def initialize(settings)
    @settings = settings
  end

  def compile
    artists = load_scrapped
    allowed, blocked = load_blacklists

    # remove duplicados por nome
    unique = artists.uniq { |a| a.key }

    # remove quem já está nas listas
    final = unique.reject do |artist|
      allowed.include?(artist.url) || blocked.include?(artist.url)
    end

    save_final(final)
    final
  end

  private

  def load_scrapped
    Dir.glob(File.join(@settings[:scrapped_path], "*.csv"))
      .flat_map { |file| CsvLoader.load_artists(file) }
  end

  def load_blacklists
    allowed_file = File.join(@settings[:blacklist_path], "allowed_artists.csv")
    blocked_file = File.join(@settings[:blacklist_path], "blocked_artists.csv")

    allowed = CsvLoader.load_artists(allowed_file).map(&:url)
    blocked = CsvLoader.load_artists(blocked_file).map(&:url)

    [allowed, blocked]
  end

  def save_final(list)
    CsvLoader.write_artists(@settings[:final_list_path], list)
  end
end