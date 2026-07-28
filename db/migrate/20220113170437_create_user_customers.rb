class CreateUserCustomers < ActiveRecord::Migration[7.0]
  def change
    create_table :user_customers do |t|
      t.bigint :customer_id
      t.bigint :user_id

      t.timestamps
    end
  end
end
