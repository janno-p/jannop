Jannop::Application.routes.draw do
  devise_for :users

  resources :coins, :except => :new do
    collection do
      get :new_regular
      get :new_anniversary
      match '/:country', :action => :show_country, :as => :show_country, :constraints => { :country => /[a-z_]+/ }
      match '/:nominal', :action => :show_nominal, :as => :show_nominal, :constraints => { :nominal => /(2\.00|1\.00|0\.50|0\.20|0\.10|0\.05|0\.02|0\.01)/ }
      match '/:year', :action => :show_year, :as => :show_year, :constraints => { :year => /\d{4}/ }
    end
  end
  
  resources :regular_coins, :controller => :coins, :except => :new
  resources :anniversary_coins, :controller => :coins, :except => :new

  root :to => "articles#index"
  
  match 'logout' => redirect('/users/sign_out')
  match 'login' => redirect('/users/sign_in')
  
  resources :git, :controller => :git_repositories, :as => :git_repositories do
    get 'reload', :on => :collection
  end

  match '/calendar(/:year(/:month))' => 'calendar#index', :as => :calendar, :constraints => {:year => /\d{4}/, :month => /\d{1,2}/}

  resources :articles
end
