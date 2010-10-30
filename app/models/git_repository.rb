class DirNotExistsValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    record.errors[attribute] << "directory name already in use. Refresh listing." if File.exists?(record.get_dir_name)
  end
end

class GitRepository < ActiveRecord::Base
  validates :name, :presence => true,
                   :uniqueness => true,
                   :length => { :minimum => 1, :maximum => 20 },
                   :dir_not_exists => true
  
  before_create :add_git_repo
  
  def get_dir_name
    repo_name = self.name
    repo_name += '.git' unless self.name =~ /\.git$/
    dir_name = GIT_CONFIG['path']
    dir_name = $1 if dir_name =~ /^((\/[^\/]+)*)?(\/+)$/
    dir_name + '/' + repo_name
  end

  def add_git_repo
    puts "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
    system("addgitrepo #{self.name}")
  end
end
