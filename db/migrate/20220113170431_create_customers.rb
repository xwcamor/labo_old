class CreateCustomers < ActiveRecord::Migration[7.0]
  def change
    create_table :customers do |t|
      t.bigint  :country_id   
      t.string  :num_doc
      t.string  :name
      t.string  :address
      t.integer :deleted

      t.timestamps
    end
  end
end
