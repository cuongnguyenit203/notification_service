
Rails.application.routes.draw do
  post "/v1/send_email", to: "notifications#send_email"
   get "up" => "rails/health#show", as: :rails_health_check
end
