Rails.application.routes.draw do

  # Defines the root path route ("/")
  # root "posts#index"

  get 'login', to: 'authentication#new'

  post 'login', to: 'authentication#create'

  delete 'logout', to: 'authentication#destroy'

  resources :managers, controller: 'users', type: 'Manager' do
    resources :projects
  end

  resources :developers, controller: 'users', type: 'Developer'

  resources :projects

end
