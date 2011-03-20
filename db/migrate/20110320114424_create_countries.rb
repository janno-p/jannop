require 'active_record/fixtures'

class CreateCountries < ActiveRecord::Migration
  def self.up
    create_table :countries do |t|
      t.string :name, :limit => 32
      t.timestamps
    end
    
    directory = %W(#{Rails.root}/db/migrate/data)
    Fixtures.create_fixtures(directory, :countries)
  end

  def self.down
    drop_table :countries
  end
end
