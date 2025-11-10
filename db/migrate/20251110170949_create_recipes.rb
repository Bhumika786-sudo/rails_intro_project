class CreateRecipes < ActiveRecord::Migration[8.0]
  def change
    create_table :recipes do |t|
      t.string :name
      t.integer :cook_time
      t.integer :servings
      t.text :instructions
      t.string :cuisine_type

      t.timestamps
    end
  end
end
