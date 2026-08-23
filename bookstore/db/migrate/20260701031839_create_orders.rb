class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :customer_name, null: false
      t.string :email, null: false
      t.text :address, null: false
      t.string :status, null: false, default: "pending"

      t.timestamps
    end

    add_index :orders, :email
  end
end
