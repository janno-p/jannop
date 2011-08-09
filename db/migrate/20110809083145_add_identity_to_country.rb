class AddIdentityToCountry < ActiveRecord::Migration
  def self.up
    add_column :countries, :identity, :string
    
    execute "UPDATE countries SET identity = 'austria' WHERE id = 1"
    execute "UPDATE countries SET identity = 'belgium' WHERE id = 2"
    execute "UPDATE countries SET identity = 'cyprus' WHERE id = 3"
    execute "UPDATE countries SET identity = 'estonia' WHERE id = 4"
    execute "UPDATE countries SET identity = 'finland' WHERE id = 5"
    execute "UPDATE countries SET identity = 'france' WHERE id = 6"
    execute "UPDATE countries SET identity = 'germany' WHERE id = 7"
    execute "UPDATE countries SET identity = 'greece' WHERE id = 8"
    execute "UPDATE countries SET identity = 'ireland' WHERE id = 9"
    execute "UPDATE countries SET identity = 'italy' WHERE id = 10"
    execute "UPDATE countries SET identity = 'luxembourg' WHERE id = 11"
    execute "UPDATE countries SET identity = 'malta' WHERE id = 12"
    execute "UPDATE countries SET identity = 'monaco' WHERE id = 13"
    execute "UPDATE countries SET identity = 'netherlands' WHERE id = 14"
    execute "UPDATE countries SET identity = 'portugal' WHERE id = 15"
    execute "UPDATE countries SET identity = 'san_marino' WHERE id = 16"
    execute "UPDATE countries SET identity = 'slovakia' WHERE id = 17"
    execute "UPDATE countries SET identity = 'slovenia' WHERE id = 18"
    execute "UPDATE countries SET identity = 'spain' WHERE id = 19"
    execute "UPDATE countries SET identity = 'vatican_city' WHERE id = 20"
    execute "UPDATE countries SET identity = 'euro_zone' WHERE id = 21"
    
    change_column :countries, :identity, :string, :null => false
    
    add_index :countries, :identity, :unique => true
  end

  def self.down
    remove_index :countries, :identity
    remove_column :countries, :identity
  end
end
