class Village < ApplicationRecord
  belongs_to :district,
    foreign_key: :district_code,
    primary_key: :code,
    inverse_of: :villages

  validates :code, presence: true, uniqueness: true
  validates :district_code, presence: true
  validates :name, presence: true
end
