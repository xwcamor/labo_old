class CreateLabCategoryDetailTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_category_detail_types do |t|
      t.string   :name
      t.string   :icon_label
      t.integer  :deleted

      t.timestamps
    end
  end
end
