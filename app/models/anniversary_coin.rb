class AnniversaryCoin < Coin
  validates :anniversary_year, :presence => true
  
  public_class_method :new, :allocate
end
