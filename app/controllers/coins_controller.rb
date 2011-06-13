# coding: utf-8

class CoinsController < ApplicationController
  include ActionView::Helpers::NumberHelper
  
  before_filter :authenticate_user!, :except => [ :index, :show, :show_country, :show_nominal, :show_year ]
  
  authorize_resource :class => false
  
  before_filter do
    @breadcrumbs['Mündid'] = coins_path
  end
  
  # GET /coins
  # GET /coins.xml
  def index
    @nominals = {}
    Coin.joins(:country).all(:order => 'nominal_value DESC, countries.name ASC').each do |coin|
      index = coin.nominal_value.to_f
      @nominals[index] ||= []
      @nominals[index] << coin
    end
    
    @latest_coins = Coin.limit(5).where('collected_at IS NOT NULL').order('collected_at DESC')

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @nominals }
    end
  end

  # GET /coins/1
  # GET /coins/1.xml
  def show
    @coin = Coin.find(params[:id])

    respond_to do |format|
      format.html # show.html.erb
      format.xml  { render :xml => @coin }
    end
  end
  
  def new_regular
    @coin = RegularCoin.new
    new
  end
  
  def new_anniversary
    @coin = AnniversaryCoin.new
    new
  end

  # GET /coins/1/edit
  def edit
    @coin = Coin.find(params[:id])
    @countries = Country.all(:order => 'name ASC')
  end

  # POST /coins
  # POST /coins.xml
  def create
    @countries = Country.all(:order => 'name ASC')
    
    coin_params = params[:coin]
    coin_collected = coin_params.delete(:collected).to_i == 1
    coin_collected_by = coin_params.delete(:collected_by)
    
    @coin = Coin.create_new(coin_params)
    
    if can? :confirm_coin, @coin
      @coin.collect(coin_collected ? Time.now : nil, coin_collected_by)
    end

    respond_to do |format|
      if @coin.save
        format.html { redirect_to(@coin, :notice => 'Coin was successfully created.') }
        format.xml  { render :xml => @coin, :status => :created, :location => @coin }
      else
        format.html { render :action => "new" }
        format.xml  { render :xml => @coin.errors, :status => :unprocessable_entity }
      end
    end
  end

  # PUT /coins/1
  # PUT /coins/1.xml
  def update
    @coin = Coin.find(params[:id])
    @countries = Country.all(:order => 'name ASC')
    
    coin_params = params[:coin]
    coin_collected = coin_params.delete(:collected).to_i == 1
    coin_collected_by = coin_params.delete(:collected_by)
    
    if can? :confirm_coin, @coin
      @coin.collect(coin_collected ? Time.now : nil, coin_collected_by)
    end

    respond_to do |format|
      if @coin.update_attributes(params[:coin])
        format.html { redirect_to(@coin, :notice => 'Coin was successfully updated.') }
        format.xml  { head :ok }
      else
        format.html { render :action => "edit" }
        format.xml  { render :xml => @coin.errors, :status => :unprocessable_entity }
      end
    end
  end

  # DELETE /coins/1
  # DELETE /coins/1.xml
  def destroy
    @coin = Coin.find(params[:id])
    @coin.destroy

    respond_to do |format|
      format.html { redirect_to(coins_url) }
      format.xml  { head :ok }
    end
  end
  
  def show_nominal
    @nominal = params[:nominal].to_f
    @breadcrumbs["#{number_to_currency(@nominal, :unit => '&euro;')}".html_safe] = show_nominal_coins_path(number_with_precision(@nominal, :precision => 2, :separator => '.'))
    @coins = RegularCoin.joins(:country).find_all_by_nominal_value(@nominal, :order => 'countries.name ASC')
  end
  
  def show_year
    @year = params[:year].to_i
    @breadcrumbs["#{@year}. mälestusmündid"] = show_year_coins_path(@year)
    @coins = AnniversaryCoin.joins(:country).find_all_by_anniversary_year(@year, :order => 'countries.name ASC')
  end
  
  def show_country
    @country_name = params[:country]
    @country_name = 'küpros' if @country_name == 'kupros'
    
    @country = Country.find_by_name(@country_name.titleize)
    
    @breadcrumbs[@country.name] = show_country_coins_path(@country.url_name)
    
    unless @country.nil?
      @coins = {
        :regular => RegularCoin.find_all_by_country_id(@country, :order => 'nominal_value ASC'),
        :anniversary => AnniversaryCoin.find_all_by_country_id(@country, :order => 'anniversary_year ASC')
      }
    else
      redirect_to coins_url 
    end
  end
  
private
  
  def new
    @countries = Country.all(:order => 'name ASC')
    respond_to do |format|
      format.html { render :new }
      format.xml { render :xml => @coin }
    end
  end
end
