Rails.application.routes.draw do

  get "pages/home"
  get "tasks/index"
  
  get "up" => "rails/health#show", as: :rails_health_check

end
