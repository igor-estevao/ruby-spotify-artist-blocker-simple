require_relative "settings"
require_relative "lib/list_compiler"
require_relative "lib/csv_loader"
require_relative "lib/artist"

compiler = ListCompiler.new(SETTINGS)
final_list = compiler.compile

puts "Gerado #{final_list.size} artistas no final_list.csv"