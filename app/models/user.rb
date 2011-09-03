class User < ActiveRecord::Base
  # Include default devise modules. Others available are:
  # :token_authenticatable, :encryptable, :confirmable, :lockable, :timeoutable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable

  # Setup accessible (or protected) attributes for your model
  attr_accessible :email, :password, :password_confirmation, :remember_me
  
  ROLES = %w[
    administrator
    coin_collector
    coin_manager
  ]
  
  def roles=(roles)
    self.roles_mask = (roles.map { |r| r.to_s } & ROLES).map { |role| 2 ** ROLES.index(role) }.sum
  end
  
  def roles
    ROLES.reject do |role|
      ((roles_mask || 0) & 2 ** ROLES.index(role)).zero?
    end
  end
  
  def is?(*required_roles)
    !(roles & required_roles.map { |r| r.to_s }).empty?
  end
  
  def active_for_authentication?
    super && account_active?
  end
end
