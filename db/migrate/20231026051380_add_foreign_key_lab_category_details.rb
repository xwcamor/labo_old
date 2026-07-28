class AddForeignKeyLabCategoryDetails < ActiveRecord::Migration[7.0]
	def up 
	  add_foreign_key :lab_category_details, :lab_category_detail_types
	end
end
