class AddForeignKeyLabSubDetails < ActiveRecord::Migration[7.0]
	def up
	  add_foreign_key :lab_sub_details, :lab_details
	  add_foreign_key :lab_sub_details, :lab_category_sub_details
	end
end