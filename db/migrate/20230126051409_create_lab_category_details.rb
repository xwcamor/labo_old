class CreateLabCategoryDetails < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_category_details do |t|
      t.bigint   :lab_category_detail_type_id
      t.string   :name
      t.integer  :num_pos
      t.integer  :is_grouped
      t.longtext :blur_calculation
      t.integer  :deleted

      t.timestamps
    end
  end
end
