class CreateCoins < ActiveRecord::Migration
  def self.up
    create_table :coins do |t|
      t.decimal :nominal_value, :scale => 2
      t.integer :country_id
      t.string :image_file_name
      t.string :image_content_type
      t.integer :image_file_size
      t.boolean :collected
      t.boolean :confirmed
      t.timestamps
    end
  end

  def self.down
    drop_table :coins
  end
end
