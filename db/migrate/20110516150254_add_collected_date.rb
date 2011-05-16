class AddCollectedDate < ActiveRecord::Migration
  def self.up
    add_column :coins, :collected_at, :date
    add_column :coins, :collected_by, :string
    
    execute <<-SQL
      UPDATE coins SET collected_at = updated_at WHERE confirmed = true
    SQL
    
    remove_column :coins, :collected
    remove_column :coins, :confirmed
  end

  def self.down
    add_column :coins, :collected, :boolean
    add_column :coins, :confirmed, :boolean
    
    execute <<-SQL
      UPDATE coins SET collected = true, confirmed = true WHERE collected_at IS NOT NULL
    SQL
    
    remove_column :coins, :collected_at
    remove_column :coins, :collected_by
  end
end
