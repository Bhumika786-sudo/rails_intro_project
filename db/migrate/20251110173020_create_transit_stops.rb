class CreateTransitStops < ActiveRecord::Migration[8.0]
  def change
    create_table :transit_stops do |t|
      t.references :transit_route, null: false, foreign_key: true
      t.string :stop_number
      t.string :name
      t.decimal :latitude
      t.decimal :longitude

      t.timestamps
    end
  end
end
