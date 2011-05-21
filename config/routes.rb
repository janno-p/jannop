Jannop::Application.routes.draw do
  devise_for :users

  resources :coins do
    match '/:nominal', :action => :show_nominal, :as => :show_nominal, :on => :collection, :constraints => { :nominal => /(2\.00|1\.00|0\.50|0\.20|0\.10|0\.05|0\.02|0\.01)/ }
  end
  
  resources :regular_coins, :controller => :coins
  resources :anniversary_coins, :controller => :coins

  root :to => "articles#index"
  
  match 'logout' => redirect('/users/sign_out')
  match 'login' => redirect('/users/sign_in')
  
  resources :git, :controller => :git_repositories, :as => :git_repositories do
    get 'reload', :on => :collection
  end

  match '/calendar(/:year(/:month))' => 'calendar#index', :as => :calendar, :constraints => {:year => /\d{4}/, :month => /\d{1,2}/}

  resources :articles
end
