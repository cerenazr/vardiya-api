class CreateShiftAssignments < ActiveRecord::Migration[8.0]
  def change
    create_table :shift_assignments do |t|
      t.references :user,  null: false, foreign_key: true
      t.references :shift, null: false, foreign_key: true
      t.integer :assigned_by_id
      t.timestamps
    end

    # Kompozit index — SADECE unique veriyoruz
    add_index :shift_assignments, [:user_id, :shift_id], unique: true
  end
end
