# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_04_08_130400) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "building_objects", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "managing_organization_id"
    t.bigint "service_organization_id"
    t.bigint "owner_organization_id"
    t.index ["category_id"], name: "index_building_objects_on_category_id"
    t.index ["managing_organization_id"], name: "index_building_objects_on_managing_organization_id"
    t.index ["owner_organization_id"], name: "index_building_objects_on_owner_organization_id"
    t.index ["service_organization_id"], name: "index_building_objects_on_service_organization_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
  end

  create_table "meters", force: :cascade do |t|
    t.string "model", null: false
    t.string "serial_number", null: false
    t.date "verification_date", null: false
    t.date "next_verification_date", null: false
    t.string "meter_type", null: false
    t.string "status", default: "active", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "building_object_id", null: false
    t.index ["building_object_id"], name: "index_meters_on_building_object_id"
    t.index ["meter_type"], name: "index_meters_on_meter_type"
    t.index ["serial_number"], name: "index_meters_on_serial_number", unique: true
    t.index ["status"], name: "index_meters_on_status"
  end

  create_table "object_infos", force: :cascade do |t|
    t.bigint "building_object_id", null: false
    t.string "identifier"
    t.string "address"
    t.decimal "area"
    t.integer "year_built"
    t.string "status"
    t.text "additional_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_object_id"], name: "index_object_infos_on_building_object_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.string "full_name"
    t.string "inn", null: false
    t.string "ogrn"
    t.string "kpp"
    t.string "address"
    t.string "phone"
    t.string "email"
    t.string "website"
    t.string "director_name"
    t.string "contact_person"
    t.string "contact_phone"
    t.string "contact_email"
    t.text "notes"
    t.string "organization_type", null: false
    t.string "status", default: "active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["inn"], name: "index_organizations_on_inn", unique: true
    t.index ["organization_type"], name: "index_organizations_on_organization_type"
    t.index ["status"], name: "index_organizations_on_status"
  end

  create_table "readings", force: :cascade do |t|
    t.bigint "meter_id", null: false
    t.decimal "value", precision: 10, scale: 2, null: false
    t.date "reading_date", null: false
    t.string "accepted_by"
    t.text "notes"
    t.string "status", default: "pending"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "building_object_id", null: false
    t.index ["building_object_id"], name: "index_readings_on_building_object_id"
    t.index ["meter_id", "reading_date"], name: "index_readings_on_meter_id_and_reading_date"
    t.index ["meter_id"], name: "index_readings_on_meter_id"
    t.index ["status"], name: "index_readings_on_status"
  end

  create_table "seals", force: :cascade do |t|
    t.string "number", null: false
    t.date "installation_date", null: false
    t.string "installed_by", null: false
    t.string "sealable_type", null: false
    t.bigint "sealable_id", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "building_object_id", null: false
    t.string "seal_type", null: false
    t.index ["building_object_id"], name: "index_seals_on_building_object_id"
    t.index ["number"], name: "index_seals_on_number", unique: true
    t.index ["sealable_type", "sealable_id"], name: "index_seals_on_sealable"
    t.index ["sealable_type", "sealable_id"], name: "index_seals_on_sealable_type_and_sealable_id"
  end

  add_foreign_key "building_objects", "categories"
  add_foreign_key "building_objects", "organizations", column: "managing_organization_id"
  add_foreign_key "building_objects", "organizations", column: "owner_organization_id"
  add_foreign_key "building_objects", "organizations", column: "service_organization_id"
  add_foreign_key "meters", "building_objects"
  add_foreign_key "object_infos", "building_objects"
  add_foreign_key "readings", "building_objects"
  add_foreign_key "readings", "meters"
  add_foreign_key "seals", "building_objects"
end
