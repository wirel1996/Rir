class CreateOrganizations < ActiveRecord::Migration[7.1]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.string :full_name
      t.string :inn, null: false
      t.string :ogrn
      t.string :kpp
      t.string :address
      t.string :phone
      t.string :email
      t.string :website
      t.string :director_name
      t.string :contact_person
      t.string :contact_phone
      t.string :contact_email
      t.text :notes
      t.string :organization_type, null: false
      t.string :status, default: 'active'

      t.timestamps
    end

    add_index :organizations, :inn, unique: true
    add_index :organizations, :organization_type
    add_index :organizations, :status
  end
end 