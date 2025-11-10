class CreateFeedbacks < ActiveRecord::Migration[8.0]
  def change
    create_table :feedbacks do |t|
      t.references :service_request, null: false, foreign_key: true
      t.integer :rating
      t.text :comment
      t.string :user_name

      t.timestamps
    end
  end
end
