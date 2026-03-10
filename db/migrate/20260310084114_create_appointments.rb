class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.integer :doctor_id
      t.integer :patient_id
      t.datetime :appointment_date
      t.string :status
      t.integer :hospital_name
      t.integer :additional_note

      t.timestamps
    end
  end
end
