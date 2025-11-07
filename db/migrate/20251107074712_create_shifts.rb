class CreateShifts < ActiveRecord::Migration[8.0]
  def change
    create_table :shifts do |t|
      t.string :title
      t.string :location
      t.datetime :starts_at
      t.datetime :ends_at
      t.text :notes

      t.timestamps
    end
  end
end
