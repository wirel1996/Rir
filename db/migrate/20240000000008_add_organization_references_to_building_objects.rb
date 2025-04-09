class AddOrganizationReferencesToBuildingObjects < ActiveRecord::Migration[7.1]
  def change
    add_reference :building_objects, :managing_organization, foreign_key: { to_table: :organizations }
    add_reference :building_objects, :service_organization, foreign_key: { to_table: :organizations }
    add_reference :building_objects, :owner_organization, foreign_key: { to_table: :organizations }
  end
end 