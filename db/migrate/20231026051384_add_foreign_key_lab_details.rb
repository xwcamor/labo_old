class AddForeignKeyLabDetails < ActiveRecord::Migration[7.0]
	def up
	  add_foreign_key :lab_details, :labs
	  #add_foreign_key :lab_details, :labs, column: :laB_id 
	  add_foreign_key :lab_details, :lab_detail_types
	end
end