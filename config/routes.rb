Jannop::Application.routes.draw do
  devise_for :users

  resources :coins

  root :to => "articles#index"
  
  match 'logout' => redirect('/users/sign_out')
  match 'login' => redirect('/users/sign_in')
  
  resources :git, :controller => :git_repositories, :as => :git_repositories do
    get 'reload', :on => :collection
  end

  match '/calendar(/:year(/:month))' => 'calendar#index', :as => :calendar, :constraints => {:year => /\d{4}/, :month => /\d{1,2}/}

  resources :articles
end
