class CreateAttendances < ActiveRecord::Migration[8.0]
  def change
    create_table :attendances do |t|
      t.references :child, null: false, foreign_key: true
      t.date :date
      t.integer :status, default: 0
      t.text :note

      t.timestamps
    end

    add_index :attendances, [ :child_id, :date ]
  end
end
