class EventRegistration < ApplicationRecord
  STATUS_PENDING = 'pending'
  STATUS_CONFIRMED = 'confirmed'

  # Validations
  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone_number, presence: true
  validates :event_name, presence: true
  validates :city, presence: true

  # Generate a 6-digit OTP and store its hash
  def generate_otp!
    otp = SecureRandom.random_number.to_s[2..7] # Simple 6-digit random
    update(otp_digest: BCrypt::Password.create(otp), otp_sent_at: Time.current)
    otp
  end

  # Check if provided OTP matches the hash and is within 5 minutes
  def verify_otp?(provided_otp)
    return false if otp_sent_at < 5.minutes.ago
    
    BCrypt::Password.new(otp_digest).is_password?(provided_otp)
  end

  def otp_expired?
    otp_sent_at < 5.minutes.ago
  end
end