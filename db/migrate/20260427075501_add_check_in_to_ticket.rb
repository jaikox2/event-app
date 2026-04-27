class AddCheckInToTicket < ActiveRecord::Migration[7.1]
  def change
    add_column :tickets, :check_in_timestamp, :timestamp
  end
end
