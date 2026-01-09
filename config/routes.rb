Rails.application.routes.draw do
  get "developers/show"
  get "managers/show"

  # Defines the root path route ("/")
  root "authentication#new"

  get '/login', to: 'authentication#new', as: :new_login

  post '/login', to: 'authentication#login', as: :login

  delete '/logout', to: 'authentication#destroy', as: :logout

  resources :users

  resources :managers, only: [:show]

  resources :developers, only: [:show]

  # get 'sign-up', to 'users#new'

  # post 'sign-up', to 'users#create'
  scope '/api' do
    resources :projects
  end


end
