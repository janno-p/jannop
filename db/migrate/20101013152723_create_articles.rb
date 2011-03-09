class CreateArticles < ActiveRecord::Migration
  def self.up
    create_table :articles do |t|
      t.string :title, :null => false, :limit => 128
      t.text :content, :null => false

      t.timestamps
    end
  end

  def self.down
    drop_table :articles
  end
end
