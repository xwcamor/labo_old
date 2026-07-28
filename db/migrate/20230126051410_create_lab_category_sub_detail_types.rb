class CreateLabCategorySubDetailTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_category_sub_detail_types do |t|
      t.string   :name
      t.integer  :deleted

      t.timestamps
    end
  end
end
