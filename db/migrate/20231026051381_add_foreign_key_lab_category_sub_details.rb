class AddForeignKeyLabCategorySubDetails < ActiveRecord::Migration[7.0]
	def up 
	  add_foreign_key :lab_category_sub_details, :lab_category_details
	  add_foreign_key :lab_category_sub_details, :lab_category_sub_detail_types
	end
end
