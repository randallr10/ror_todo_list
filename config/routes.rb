Rails.application.routes.draw do

  get "pages/home"

  get "/search", to: "tasks#search"
  resources :tasks
  
  get "up" => "rails/health#show", as: :rails_health_check

end
