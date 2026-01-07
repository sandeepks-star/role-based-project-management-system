Rails.application.routes.draw do

  # Defines the root path route ("/")
  # root "posts#index"

  post 'login', to: 'authentication#login'

  resources :users

  resources :projects

end
