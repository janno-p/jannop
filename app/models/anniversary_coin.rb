class AnniversaryCoin < Coin
  validates :anniversary_year, :presence => true
  
  public_class_method :new, :allocate
  
  def self.release_years
    (2004..(Time.now.year)).to_a.reverse
  end
end
