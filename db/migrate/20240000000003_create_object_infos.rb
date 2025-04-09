class CreateObjectInfos < ActiveRecord::Migration[7.1]
  def change
    create_table :object_infos do |t|
      t.references :building_object, null: false, foreign_key: true
      t.string :identifier
      t.string :address
      t.decimal :area
      t.integer :year_built
      t.string :status
      t.text :additional_info

      t.timestamps
    end
  end
end 