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

ActiveRecord::Schema[8.1].define(version: 2026_02_24_123000) do
  create_table "cities", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.decimal "latitude", precision: 14, scale: 10
    t.decimal "longitude", precision: 14, scale: 10
    t.string "name", null: false
    t.string "province_code", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_cities_on_code", unique: true
    t.index ["province_code"], name: "index_cities_on_province_code"
  end

  create_table "districts", force: :cascade do |t|
    t.string "city_code", null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.decimal "latitude", precision: 14, scale: 10
    t.decimal "longitude", precision: 14, scale: 10
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["city_code"], name: "index_districts_on_city_code"
    t.index ["code"], name: "index_districts_on_code", unique: true
  end

  create_table "provinces", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.decimal "latitude", precision: 14, scale: 10
    t.decimal "longitude", precision: 14, scale: 10
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_provinces_on_code", unique: true
  end

  create_table "villages", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "district_code", null: false
    t.decimal "latitude", precision: 14, scale: 10
    t.decimal "longitude", precision: 14, scale: 10
    t.string "name", null: false
    t.string "postal_code"
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_villages_on_code", unique: true
    t.index ["district_code"], name: "index_villages_on_district_code"
  end

  add_foreign_key "cities", "provinces", column: "province_code", primary_key: "code"
  add_foreign_key "districts", "cities", column: "city_code", primary_key: "code"
  add_foreign_key "villages", "districts", column: "district_code", primary_key: "code"
end
