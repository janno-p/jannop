class Country < ActiveRecord::Base
  
  def url_name
    name.parameterize('_')
  end
  
end
