class Province < ApplicationRecord
  has_many :cities,
    foreign_key: :province_code,
    primary_key: :code,
    inverse_of: :province,
    dependent: :restrict_with_error

  validates :code, presence: true, uniqueness: true
  validates :name, presence: true
end
