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
  task :start do ; end
  task :stop do ; end
  task :restart, :roles => :app, :except => { :no_release => true } do
    run "#{try_sudo} touch #{File.join(current_path,'tmp','restart.txt')}"
  end
end