class Coin < ActiveRecord::Base
  has_attached_file :image,
                    :url => "/coins/:id/:basename.:extension",
                    :path => ":rails_root/public/coins/:id/:basename.:extension",
                    :styles => { :normal => '150x150>' },
                    :default_style => :normal
	validates_attachment_size :image, :less_than => 2.megabytes
	
	belongs_to :country
	
	validates :nominal_value, :inclusion => { :in => [ 0.01, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2 ] }
end
