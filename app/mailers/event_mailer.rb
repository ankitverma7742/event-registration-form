class EventMailer < ApplicationMailer
  default from: 'no-reply@eventreg-app.com'

  def confirmation_email(registration)
    @registration = registration
    
    # PDF Generate kar rahe hain
    pdf = TicketPdfService.new(registration).generate
    
    # Email ke saath Attach kar rahe hain
    attachments["event_ticket.pdf"] = pdf
    
    mail(to: @registration.email, subject: 'Your Event Ticket is Attached!')
  end
end