class CreateLabCategorySubDetails < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_category_sub_details do |t|
      t.bigint   :lab_category_detail_id
      t.bigint   :lab_category_sub_detail_type_id
      t.string   :name
      t.integer  :num_pos
      t.integer  :is_required
      t.integer  :is_blocked
      t.integer  :is_blur
      t.integer  :is_reuse
      t.string   :reuse_value
      t.integer  :is_imported
      t.string   :imported_value
      t.string   :imported_remove_value
      t.integer  :deleted

      t.timestamps
    end
  end
end
