class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new
    
    can :read, :all
    cannot :read, :git_repository
    
    can [:show_country, :show_nominal, :show_year], :coin
        
    can :manage, :all if user.is? :administrator    
    can :update, :coin if user.is? :coin_collector, :coin_manager
    can :confirm_coin, :coin if user.is? :coin_manager
  end
end
