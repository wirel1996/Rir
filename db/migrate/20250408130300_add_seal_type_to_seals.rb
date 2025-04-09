class AddSealTypeToSeals < ActiveRecord::Migration[7.1]
  def change
    add_column :seals, :seal_type, :string, null: false
  end
end 