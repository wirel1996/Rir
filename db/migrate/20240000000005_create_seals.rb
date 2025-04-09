class CreateSeals < ActiveRecord::Migration[7.1]
  def change
    create_table :seals do |t|
      t.string :number, null: false
      t.date :installation_date, null: false
      t.string :installed_by, null: false
      t.references :sealable, polymorphic: true, null: false
      t.text :notes

      t.timestamps
    end

    add_index :seals, :number, unique: true
    add_index :seals, [:sealable_type, :sealable_id]
  end
end 