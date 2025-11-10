class CreateServiceRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :service_requests do |t|
      t.string :request_type
      t.string :status
      t.string :address
      t.string :ward
      t.date :date_created
      t.text :description

      t.timestamps
    end
  end
end
