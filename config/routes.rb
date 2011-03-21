Jannop::Application.routes.draw do
  match '/coins/nominals' => 'coins#nominals', :via => :get
  match '/coins/nominal/:value' => 'coins#nominal', :via => :get, :constraints => { :value => /(0\.01)|(0\.02)|(0\.05)|(0\.10)|(0\.20)|(0\.50)|(1\.00)|(2\.00)/ }
  
  resources :coins

  root :to => "articles#index"
  
  match 'logout' => 'site#logout'
  match 'login' => 'site#login'
  
  resources :git, :controller => :git_repositories, :as => :git_repositories do
    get 'reload', :on => :collection
  end

  match '/calendar(/:year(/:month))' => 'calendar#index', :as => :calendar, :constraints => {:year => /\d{4}/, :month => /\d{1,2}/}
  
  controller :site do
    match 'site(/:action)'
  end

  resources :users
  resources :articles
end
