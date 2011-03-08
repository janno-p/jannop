class Article < ActiveRecord::Base
  TEASER_BREAK = '<!--break-->'
  
  def has_teaser?
    self.content.include?(TEASER_BREAK)
  end
  
  def teaser
    index = self.content.index(TEASER_BREAK)
    index.nil? ? self.content : self.content[0...index]
  end
end
