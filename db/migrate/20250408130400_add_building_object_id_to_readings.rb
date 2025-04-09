class AddBuildingObjectIdToReadings < ActiveRecord::Migration[7.1]
  def change
    add_reference :readings, :building_object, null: false, foreign_key: true
  end
end 