class CreateLabCategorySubDetailOptions < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_category_sub_detail_options do |t|
      t.bigint   :lab_category_sub_detail_id
      t.string   :name
      t.integer  :deleted

      t.timestamps
    end
  end
end
