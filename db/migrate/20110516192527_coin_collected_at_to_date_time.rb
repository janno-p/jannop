class CoinCollectedAtToDateTime < ActiveRecord::Migration
  def self.up
    change_column :coins, :collected_at, :datetime
  end

  def self.down
    change_column :coins, :collected_at, :date
  end
end
