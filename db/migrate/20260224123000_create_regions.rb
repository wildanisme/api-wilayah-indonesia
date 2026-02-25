class CreateRegions < ActiveRecord::Migration[8.1]
  def change
    create_table :provinces do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.decimal :latitude, precision: 14, scale: 10
      t.decimal :longitude, precision: 14, scale: 10
      t.timestamps
    end
    add_index :provinces, :code, unique: true

    create_table :cities do |t|
      t.string :code, null: false
      t.string :province_code, null: false
      t.string :name, null: false
      t.decimal :latitude, precision: 14, scale: 10
      t.decimal :longitude, precision: 14, scale: 10
      t.timestamps
    end
    add_index :cities, :code, unique: true
    add_index :cities, :province_code
    add_foreign_key :cities, :provinces, column: :province_code, primary_key: :code

    create_table :districts do |t|
      t.string :code, null: false
      t.string :city_code, null: false
      t.string :name, null: false
      t.decimal :latitude, precision: 14, scale: 10
      t.decimal :longitude, precision: 14, scale: 10
      t.timestamps
    end
    add_index :districts, :code, unique: true
    add_index :districts, :city_code
    add_foreign_key :districts, :cities, column: :city_code, primary_key: :code

    create_table :villages do |t|
      t.string :code, null: false
      t.string :district_code, null: false
      t.string :name, null: false
      t.decimal :latitude, precision: 14, scale: 10
      t.decimal :longitude, precision: 14, scale: 10
      t.string :postal_code
      t.timestamps
    end
    add_index :villages, :code, unique: true
    add_index :villages, :district_code
    add_foreign_key :villages, :districts, column: :district_code, primary_key: :code
  end
end
