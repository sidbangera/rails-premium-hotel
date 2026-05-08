class CreateRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :rooms do |t|
      t.string :room_number
      t.integer :capacity
      t.decimal :price_per_night
      t.text :description

      t.timestamps
    end
  end
end
