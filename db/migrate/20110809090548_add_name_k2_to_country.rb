# coding: utf-8

class AddNameK2ToCountry < ActiveRecord::Migration
  def self.up
    add_column :countries, :name_k2, :string
    
    execute "UPDATE countries SET name_k2 = 'Austria' WHERE id = 1"
    execute "UPDATE countries SET name_k2 = 'Belgia' WHERE id = 2"
    execute "UPDATE countries SET name_k2 = 'Küprose' WHERE id = 3"
    execute "UPDATE countries SET name_k2 = 'Eesti' WHERE id = 4"
    execute "UPDATE countries SET name_k2 = 'Soome' WHERE id = 5"
    execute "UPDATE countries SET name_k2 = 'Prantsusmaa' WHERE id = 6"
    execute "UPDATE countries SET name_k2 = 'Saksamaa' WHERE id = 7"
    execute "UPDATE countries SET name_k2 = 'Kreeka' WHERE id = 8"
    execute "UPDATE countries SET name_k2 = 'Iirimaa' WHERE id = 9"
    execute "UPDATE countries SET name_k2 = 'Itaalia' WHERE id = 10"
    execute "UPDATE countries SET name_k2 = 'Luksemburgi' WHERE id = 11"
    execute "UPDATE countries SET name_k2 = 'Malta' WHERE id = 12"
    execute "UPDATE countries SET name_k2 = 'Monaco' WHERE id = 13"
    execute "UPDATE countries SET name_k2 = 'Hollandi' WHERE id = 14"
    execute "UPDATE countries SET name_k2 = 'Portugali' WHERE id = 15"
    execute "UPDATE countries SET name_k2 = 'San Marino' WHERE id = 16"
    execute "UPDATE countries SET name_k2 = 'Slovakkia' WHERE id = 17"
    execute "UPDATE countries SET name_k2 = 'Sloveenia' WHERE id = 18"
    execute "UPDATE countries SET name_k2 = 'Hispaania' WHERE id = 19"
    execute "UPDATE countries SET name_k2 = 'Vatikani' WHERE id = 20"
    execute "UPDATE countries SET name_k2 = 'Euroala riikide' WHERE id = 21"
    
    change_column :countries, :name_k2, :string, :null => false
  end

  def self.down
    remove_column :countries, :name_k2
  end
end
