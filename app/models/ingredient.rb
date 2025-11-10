class Ingredient < ApplicationRecord
  has_many :recipe_ingredients
  has_many :recipes, through: :recipe_ingredients
  
  validates :name, presence: true, uniqueness: true
  validates :calories, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end