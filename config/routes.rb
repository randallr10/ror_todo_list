Rails.application.routes.draw do

  get "pages/home"
  
  get "tasks/index"
  get "/search", to: "tasks#search"
  get "tasks/:id", to: "tasks#show", as: :task
  
  get "up" => "rails/health#show", as: :rails_health_check

end
