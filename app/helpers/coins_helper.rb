module CoinsHelper
  def show_nominal(coin)
    number_to_currency(coin.nominal_value, :unit => '&euro;')
  end
  
  def country_path(coin)
    show_country_coins_path(coin.country.identity)
  end
end
