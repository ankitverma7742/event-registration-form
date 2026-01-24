class EventRegistrationsController < ApplicationController
  def new
    @registration = EventRegistration.new
  end

  def create
    @registration = EventRegistration.new(registration_params)

    if @registration.save
      # Generate 6-digit OTP
      otp_code = @registration.generate_otp!
      
      # Send SMS via Twilio (Yahan hum otp_code pass kar rahe hain)
      send_sms(@registration.phone_number, otp_code)
      
      redirect_to verify_otp_path(id: @registration.id), notice: "Registration created! Please verify your mobile number."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def registration_params
    params.require(:event_registration).permit(:name, :email, :phone_number, :event_name, :city)
  end

  # Yahan (otp_code) add kiya hai line no. 34 par
  def send_sms(to, otp_code)
    client = Twilio::REST::Client.new
    message = client.messages.create(
      body: "Your Event Verification OTP is: #{otp_code}. Valid for 5 minutes.",
      from: Rails.application.credentials.twilio[:phone_number],
      to: to
    )
  end
end