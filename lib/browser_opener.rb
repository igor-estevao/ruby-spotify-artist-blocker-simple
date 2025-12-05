module BrowserOpener
  def self.open(url)
    if RUBY_PLATFORM.include?("darwin")
      system("open '#{url}'") # macOS
    elsif RUBY_PLATFORM.include?("linux")
      system("xdg-open '#{url}'")
    else
      system("start #{url}")  # Windows
    end
  end
end