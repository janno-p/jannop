set :application, "jannop.org"
set :deploy_to, "/var/rails_apps/jannop"
set :user, "kasutaja"

role :web, application
role :app, application
role :db,  application, :primary => true

set :scm, :git
set :scm_username, "janno"
set :scm_password, "stremmok"
set :repository, "http://janno:stremmok@git.jannop.org/site.git"
set :branch, "master"
set :scm_verbose, true
set :use_sudo, false

namespace :deploy do
  
  after "deploy:setup", "deploy:ckeditor:setup", "deploy:coins:setup"
  after "deploy:symlink", "deploy:ckeditor:symlink", "deploy:coins:symlink"
  
  task :start do ; end
  task :stop do ; end
  task :restart, :roles => :app, :except => { :no_release => true } do
    run "#{try_sudo} touch #{File.join(current_path,'tmp','restart.txt')}"
  end
  
  namespace :ckeditor do
    desc "Create the ckeditor dir in shared path"
    task :setup do
      run "cd #{shared_path}; mkdir ckeditor"
    end
    desc "Link ckeditor from shared to common"
    task :symlink do
      run "cd #{current_path}/public; rm -rf ckeditor_assets; ln -s #{shared_path}/ckeditor ckeditor_assets"
    end
  end
  
  namespace :coins do
    desc "Create the directory for coin assets"
    task :setup do
      run "cd #{shared_path}; mkdir coins"
    end
    desc "Link coins from shared to common"
    task :symlink do
      run "cd #{current_path}/public; rm -rf coins; ln -s #{shared_path}/coins coins"
    end
  end
end