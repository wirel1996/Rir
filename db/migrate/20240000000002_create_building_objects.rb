class CreateBuildingObjects < ActiveRecord::Migration[7.1]
  def change
    create_table :building_objects do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end 