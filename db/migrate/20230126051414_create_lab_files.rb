class CreateLabFiles < ActiveRecord::Migration[7.0]
  def change
    create_table :lab_files do |t|
      t.string   :name
      t.string   :description
      t.integer  :lab_category_detail_id
      t.integer  :lab_id
      t.integer  :deleted

      t.timestamps
    end
  end
end
