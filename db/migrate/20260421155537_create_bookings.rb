class CreateBookings < ActiveRecord::Migration[7.1]
  def change
    create_table :bookings do |t|
      t.references :event, null: false
      t.string :email
      t.integer :quantity

      t.timestamps
    end
  end
end
