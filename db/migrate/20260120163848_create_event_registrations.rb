class CreateEventRegistrations < ActiveRecord::Migration[8.1]
  def change
    create_table :event_registrations do |t|
      t.string :name
      t.string :email
      t.string :phone_number
      t.string :event_name
      t.string :city
      t.string :otp_digest
      t.datetime :otp_sent_at
      t.string :status

      t.timestamps
    end
  end
end
