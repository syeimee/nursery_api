class CreateFormEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :form_entries do |t|
      t.string :name, null: false, limit: 100
      t.string :email, null: false, limit: 255
      t.text :message

      t.timestamps null: true
    end
  end
end
