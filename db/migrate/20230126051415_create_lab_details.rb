class CreateLabDetails < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_details do |t|
      t.bigint   :lab_id
      t.bigint   :lab_detail_type_id
      t.bigint   :user_id
      t.integer  :lab_file_id 
      t.integer  :deleted      

      t.timestamps
    end
  end
end
