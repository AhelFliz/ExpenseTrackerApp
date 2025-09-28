Rails.application.routes.draw do
  resources :expenses

  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'

  root "expenses#index"
end
