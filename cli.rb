# cli.rb
require_relative "lib/list_compiler"
require_relative "lib/csv_loader"
require_relative "lib/browser_opener"
require_relative "lib/classifier"
require_relative "settings"

puts "\nArtist Compiler CLI"
puts "------------------------"
puts "1) Classificar artistas manualmente (terminal)"
puts "2) Classificar artistas abrindo no navegador"
puts "3) Atualizar allowed/blocked"
puts "4) Gerar final_list"
print "\nEscolha: "
option = gets.strip

compiler = ListCompiler.new(SETTINGS)

case option
when "1"
  Classifier.classify_from_terminal
when "2"
  Classifier.classify_with_browser
when "3"
  load "scripts/update_allowed.rb"
when "4"
  compiler.compile
  puts "final_list atualizado!"
else
  puts "Opção inválida."
end