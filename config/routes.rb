Rails.application.routes.draw do
  get "developers/show"
  get "managers/show"

  # Defines the root path route ("/")
  root "authentication#login"

  # get '/login', to: 'authentication#new'

  post '/login', to: 'authentication#login', as: :login

  resources :users

  resources :managers, only: [:show]

  resources :developers, only: [:show]

  # get 'sign-up', to 'users#new'

  # post 'sign-up', to 'users#create'

  resources :projects

end
