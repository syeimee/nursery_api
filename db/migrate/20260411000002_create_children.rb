class CreateChildren < ActiveRecord::Migration[8.0]
  def change
    create_table :children do |t|
      t.references :group, null: false, foreign_key: true
      t.string :name, limit: 50
      t.string :class_name, limit: 20

      t.timestamps
    end
  end
end
