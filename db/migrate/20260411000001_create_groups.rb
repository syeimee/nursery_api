class CreateGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :groups do |t|
      t.string :name, limit: 50
      t.string :sheet_id, limit: 100

      t.timestamps
    end
  end
end
