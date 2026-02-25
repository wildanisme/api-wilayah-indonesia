class City < ApplicationRecord
  belongs_to :province,
    foreign_key: :province_code,
    primary_key: :code,
    inverse_of: :cities
  has_many :districts,
    foreign_key: :city_code,
    primary_key: :code,
    inverse_of: :city,
    dependent: :restrict_with_error

  validates :code, presence: true, uniqueness: true
  validates :province_code, presence: true
  validates :name, presence: true
end
