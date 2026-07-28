class CreateUserSupervisors < ActiveRecord::Migration[7.0]
  def change
    create_table :user_supervisors do |t|
      t.bigint :supervisor_id
      t.bigint :user_id

      t.timestamps
    end
  end
end
