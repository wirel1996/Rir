class CreateMeters < ActiveRecord::Migration[7.1]
  def change
    create_table :meters do |t|
      t.string :model, null: false
      t.string :serial_number, null: false
      t.date :verification_date, null: false
      t.date :next_verification_date, null: false
      t.string :meter_type, null: false
      t.string :status, null: false, default: 'active'
      t.text :notes

      t.timestamps
    end

    add_index :meters, :serial_number, unique: true
    add_index :meters, :meter_type
    add_index :meters, :status
  end
end 