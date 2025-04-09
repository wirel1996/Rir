class CreateReadings < ActiveRecord::Migration[7.1]
  def change
    create_table :readings do |t|
      t.references :meter, null: false, foreign_key: true
      t.decimal :value, null: false, precision: 10, scale: 2
      t.date :reading_date, null: false
      t.string :accepted_by
      t.text :notes
      t.string :status, default: 'pending'

      t.timestamps
    end

    add_index :readings, [:meter_id, :reading_date]
    add_index :readings, :status
  end
end 