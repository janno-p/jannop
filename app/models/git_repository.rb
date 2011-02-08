class GitRepository < ActiveRecord::Base
  validates :name, :presence => true,
                   :uniqueness => true,
                   :length => { :minimum => 1, :maximum => 20 },
                   :format => { :with => /^[a-z0-9-]+$/ }
  
  before_create :create_repository
  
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
  
  def self.repository_root
    root_name = GIT_CONFIG['path']
    root_name =~ /^((\/[^\/]+)*)?(\/+)$/ ? $1 : root_name
  end
  
  private
  
  def create_repository
    unless File.exists?(self.repo_path)
      # Call special program which creates new Git repository
      # with Apache2 www-data permissions
      system("addgitrepo #{self.name}")
      # Check if Git repository creation was successful
      unless File.exists?(self.repo_path)
        self.errors.add_to_base("Failed to create new Git repository")
        false
      end
    end
  end
end