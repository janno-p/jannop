class Article < ActiveRecord::Base
  TEASER_BREAK = '<!--break-->'
  
  validates :title, :presence => true, :length => { :minimum => 1, :maximum => 128 }
  validates :content, :presence => true
  
  def has_teaser?
    self.content.include?(TEASER_BREAK)
  end
  
  def teaser
    index = self.content.index(TEASER_BREAK)
    index.nil? ? self.content : self.content[0...index]
  end
  
  def body
    index = self.content.index(TEASER_BREAK) + TEASER_BREAK.length
    index.nil? ? self.content : self.content[index..-1]
  end
end
