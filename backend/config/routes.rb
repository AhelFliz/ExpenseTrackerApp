Rails.application.routes.draw do
  resources :expenses

  get  "/profile", to: "profiles#show"

  post "/login", to: "authentication#login"
  post "/register", to: "authentication#register"
end
