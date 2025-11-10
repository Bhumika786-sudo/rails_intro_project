class CreateTransitRoutes < ActiveRecord::Migration[8.0]
  def change
    create_table :transit_routes do |t|
      t.string :route_number
      t.string :name
      t.string :route_type
      t.string :coverage_area

      t.timestamps
    end
  end
end
