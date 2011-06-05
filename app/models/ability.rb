class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new
    
    can :read, :all
    cannot :read, :git_repository
    
    can [:show_country, :show_nominal, :show_year], :coin
    
    if user.is? :administrator
      can :manage, :all
    end
    
    can :update, :coin if user.is? :coin_collector or user.is? :coin_manager
    can :confirm_coin, :coin if user.is? :coin_manager
  end
end
