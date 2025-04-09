class AddBuildingObjectIdToMeters < ActiveRecord::Migration[7.1]
  def change
    add_reference :meters, :building_object, null: false, foreign_key: true
  end
end 