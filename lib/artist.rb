class Artist
  attr_accessor :name, :url

  def initialize(name, url)
    @name = (name || "").strip
    @url = url.strip
  end

  def key
    url.downcase
  end
end