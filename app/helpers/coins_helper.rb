module CoinsHelper
  def show_nominal(coin)
    number_to_currency(coin.nominal_value, :unit => '&euro;')
  end
end
