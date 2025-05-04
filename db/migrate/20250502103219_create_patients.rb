class CreatePatients < ActiveRecord::Migration[7.2]
  def change
    create_table :patients do |t|
      t.string :name
      t.string :email
      t.date :date_of_birth
      t.string :gender
      t.string :mobile_number
      t.text :address
      t.date :appointment_date
      t.text :notes
      t.integer :doctor_id, null: false

      t.timestamps
    end
  end
end
