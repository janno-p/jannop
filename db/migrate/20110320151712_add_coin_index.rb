class AddCoinIndex < ActiveRecord::Migration
  def self.up
    add_index :coins, [ :nominal_value, :country_id ], :unique => true
  end

  def self.down
    remove_index :coins, [ :nominal_value, :country_id ]
  end
end
