class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :room, null: false, foreign_key: true
      t.date :check_in_date
      t.date :check_out_date
      t.decimal :total_price
      t.string :status

      t.timestamps
    end
  end
end
