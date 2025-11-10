class Feedback < ApplicationRecord
  belongs_to :service_request
  
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :user_name, presence: true
  validates :comment, presence: true
end