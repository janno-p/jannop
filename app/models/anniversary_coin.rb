class AnniversaryCoin < Coin
  validate :anniversary_year, :presence => true
end
