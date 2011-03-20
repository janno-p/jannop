class Coin < ActiveRecord::Base
  NOMINALS = [ 0.01, 0.02, 0.05, 0.10, 0.20, 0.50, 1.00, 2.00 ]
  
  has_attached_file :image,
                    :url => "/coins/:id/:basename.:extension",
                    :path => ":rails_root/public/coins/:id/:basename.:extension",
                    :styles => { :normal => '150x150>' },
                    :default_style => :normal
  belongs_to :country
  
	validates_attachment_size :image, :less_than => 2.megabytes
	validates :nominal_value, :inclusion => { :in => NOMINALS }
end
