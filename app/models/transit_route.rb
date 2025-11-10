class TransitRoute < ApplicationRecord
  has_many :transit_stops, dependent: :destroy
  
  validates :route_number, presence: true, uniqueness: true
  validates :name, presence: true
end