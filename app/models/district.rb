class District < ApplicationRecord
  belongs_to :city,
    foreign_key: :city_code,
    primary_key: :code,
    inverse_of: :districts
  has_many :villages,
    foreign_key: :district_code,
    primary_key: :code,
    inverse_of: :district,
    dependent: :restrict_with_error

  validates :code, presence: true, uniqueness: true
  validates :city_code, presence: true
  validates :name, presence: true
end
