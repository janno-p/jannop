class AddAnniversaryCoin < ActiveRecord::Migration
  def self.up
    remove_index :coins, [:nominal_value, :country_id]
    add_column :coins, :type, :string
    add_column :coins, :anniversary_year, :integer
    
    execute <<-SQL
      UPDATE coins SET type = 'RegularCoin'
    SQL
    
    change_column :coins, :type, :string, :null => false
  end

  def self.down
    remove_column :coins, :anniversary_year
    remove_column :coins, :type
    add_index :coins, [:nominal_value, :country_id], :unique => true
  end
end
