class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.text :description
      t.decimal :price, null: false, precision: 8, scale: 2
      t.string :cover_image

      t.timestamps
    end

    add_index :books, :title
  end
end
