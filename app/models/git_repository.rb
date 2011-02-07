class GitRepository < ActiveRecord::Base
  validates :name, :presence => true,
                   :uniqueness => true,
                   :length => { :minimum => 1, :maximum => 20 },
                   :format => { :with => /^[a-z0-9-]+$/ }
  
  def repo_name
    self.name.nil? ? nil : "#{self.name}.git"
  end
  
  def repo_name=(value)
    self.name = value =~ /^(.+)\.git$/ ? $1 : value
  end
  
  def repo_path
    "#{GitRepository.repository_root}/#{self.name}.git"
  end
  
  def self.names
    find(:all, :select => :name).map(&:name)
  end
  
  def create_repository
    unless File.exists?(record.repo_path)
      system("addgitrepo #{self.name}")
    end
  end
  
  def self.repository_root
    root_name = GIT_CONFIG['path']
    root_name =~ /^((\/[^\/]+)*)?(\/+)$/ ? $1 : root_name
  end
end