# config/initializers/twilio.rb

Twilio.configure do |config|
  # Rails credentials se keys load kar rahe hain
  config.account_sid = Rails.application.credentials.twilio[:account_sid]
  config.auth_token = Rails.application.credentials.twilio[:auth_token]
end