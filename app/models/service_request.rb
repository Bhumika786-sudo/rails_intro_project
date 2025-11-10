class ServiceRequest < ApplicationRecord
  has_many :feedbacks, dependent: :destroy
  
  validates :request_type, presence: true
  validates :status, presence: true
  validates :address, presence: true
end
