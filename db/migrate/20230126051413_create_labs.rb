class CreateLabs < ActiveRecord::Migration[7.0]
  def change
    create_table :labs do |t|
      t.bigint   :lab_category_detail_id
      t.date     :date_rehearsal
      t.bigint   :user_id
      t.bigint   :validate_user_id
      t.integer  :state
      t.integer  :deleted

      t.timestamps
    end
  end
end
