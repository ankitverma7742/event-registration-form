Rails.application.routes.draw do
  root "event_registrations#new"
  
  resources :event_registrations, only: [:new, :create]
  
  # Custom route for OTP verification
  get 'verify/:id', to: 'otp_verifications#show', as: :verify_otp
  post 'verify/:id', to: 'otp_verifications#verify', as: :verify_otp_post
  
  # Success page
  get 'success', to: 'pages#success', as: :success
end