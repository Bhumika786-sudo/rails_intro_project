class TransitStop < ApplicationRecord
  belongs_to :transit_route
  
  validates :stop_number, presence: true
  validates :name, presence: true
  validates :latitude, presence: true
  validates :longitude, presence: true
end
