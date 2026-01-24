class OtpVerificationsController < ApplicationController
  before_action :set_registration

  def show
  end

  def verify
    if @registration.verify_otp?(params[:otp_code])
      # Status update karein
      @registration.update(status: EventRegistration::STATUS_CONFIRMED, otp_digest: nil)
      
      # YAHAN EMAIL SEND KAR RAHE HAIN (NAYI LINE)
      EventMailer.confirmation_email(@registration).deliver_now
      
      redirect_to success_path, notice: "Event Registration Successful! Check your email."
    elsif @registration.otp_expired?
      redirect_to verify_otp_path(id: @registration.id), alert: "OTP has expired. Please contact support."
    else
      flash.now[:alert] = "Invalid OTP. Please try again."
      render :show, status: :unprocessable_entity
    end
  end

  private

  def set_registration
    @registration = EventRegistration.find(params[:id])
  end
end