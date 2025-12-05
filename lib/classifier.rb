require_relative "../settings"
require_relative "csv_loader"
require_relative "browser_opener"
require_relative "artist"

class Classifier
  def self.classify_from_terminal
    file = SETTINGS[:final_list_path]
    artists = CsvLoader.load_artists(file)

    artists.each do |artist|
      loop do
        puts "\n#{artist.name} -> #{artist.url}"
        puts "[a] allow, [b] block, [o] abrir no navegador, [enter] pular"
        print "> "
        choice = STDIN.gets.strip.downcase

        case choice
        when "a"
          append_to("allowed_artists.csv", artist)
          artists.delete(artist)
          break
        when "b"
          append_to("blocked_artists.csv", artist)
          artists.delete(artist)
          break
        when "o"
          BrowserOpener.open(artist.url)
          puts "Aberto no navegador! Volte aqui para decidir."
        when ""
          break
        else
          puts "Opção inválida."
        end
      end
    end

    puts "\nClassificação concluída!"
  end

  def self.classify_with_browser
    file = SETTINGS[:final_list_path]
    artists = CsvLoader.load_artists(file)

    artists.each do |artist|
      BrowserOpener.open(artist.url)
      sleep 0.3

      puts "\n#{artist.name} -> #{artist.url}"
      puts "[a] allow, [b] block, [enter] pular"
      choice = STDIN.gets.strip.downcase

      case choice
      when "a" then append_to("allowed_artists.csv", artist)
      when "b" then append_to("blocked_artists.csv", artist)
      end
    end

    puts "\nClassificação usando navegador finalizada!"
  end

  def self.append_to(list_name, artist)
    path = File.join(SETTINGS[:blacklist_path], list_name)
    existing = CsvLoader.load_artists(path)
    existing << artist
    CsvLoader.write_artists(path, existing)
  end
end