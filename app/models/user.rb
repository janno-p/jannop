require 'digest/sha1'

class User < ActiveRecord::Base
  attr_accessor :password_confirmation

  validates :name, :presence => true, :uniqueness => true
  validates :password, :confirmation => true
  validate :password_non_blank

  after_destroy :assert_not_last_user

  def password
    @password
  end

  def password=(pwd)
    @password = pwd
    return if pwd.blank?
    create_new_salt
    self.hashed_password = User.encrypted_password(self.password, self.salt)
  end

  def self.authenticate(name, password)
    user = self.find_by_name(name)
    return user unless user
    expected_password = encrypted_password(password, user.salt)
    expected_password == user.hashed_password ? user : nil
  end

private

  def password_non_blank
    errors.add(:password, "Missing password") if password.blank?
  end

  def assert_not_last_user
    raise "Can't delete last user" if User.count.zero?
  end

  def create_new_salt
    self.salt = self.object_id.to_s + rand.to_s
  end

  def self.encrypted_password(password, salt)
    string_to_hash = password + "wibble" + salt
    Digest::SHA1.hexdigest(string_to_hash)
  end
end
