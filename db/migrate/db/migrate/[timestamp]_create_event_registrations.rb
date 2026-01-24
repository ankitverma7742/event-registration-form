class CreateEventRegistrations < ActiveRecord::Migration[7.1]
  def change
    create_table :event_registrations do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone_number, null: false
      t.string :event_name, null: false
      t.string :city, null: false
      t.string :otp_digest
      t.datetime :otp_sent_at
      t.string :status, default: 'pending'

      t.timestamps
    end
  end
end