class Review < ApplicationRecord
  belongs_to :recipe
  
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :user_name, presence: true
  validates :comment, presence: true
end