class CreateTickets < ActiveRecord::Migration[7.1]
  def change
    create_table :tickets do |t|
      t.references :booking, null: false
      t.references :event, null: false
      t.string :barcode, null: false

      t.timestamps
    end
  end
end
