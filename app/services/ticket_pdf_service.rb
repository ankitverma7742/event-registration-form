require 'prawn/table' # YEH LINE MISSING THI, ISLIYE ERROR AA RAHA THA

class TicketPdfService
  def initialize(registration)
    @registration = registration
  end

  def generate
    Prawn::Document.new do |pdf|
      # Header Style
      pdf.fill_color "007bff"
      pdf.text "EVENT TICKET", size: 30, style: :bold, align: :center
      pdf.fill_color "000000"
      
      pdf.move_down 20

      # User Details Table
      pdf.bounding_box([0, pdf.cursor], width: 540) do
        pdf.table([
          ["Name:", @registration.name],
          ["Email:", @registration.email],
          ["Mobile:", @registration.phone_number]
        ], position: :center, column_widths: [100, 440])
      end

      pdf.move_down 20

      # Event Details Box
      pdf.bounding_box([0, pdf.cursor], width: 540, height: 150) do
        pdf.stroke_bounds
        pdf.move_down 10
        pdf.text "Event Details", size: 18, style: :bold
        pdf.move_down 10
        
        pdf.text "Event: #{@registration.event_name}", size: 14
        pdf.text "City: #{@registration.city}", size: 14
        pdf.text "Status: Confirmed", size: 14, color: "008000"
      end

      # Footer
      pdf.move_down 20
      pdf.text "Thank you for registering!", align: :center, color: "555555"
    end.render
  end
end