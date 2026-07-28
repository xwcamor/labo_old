class AddForeignKeyLabCategorySubDetailOptions < ActiveRecord::Migration[7.0]
	def up 
	  add_foreign_key :lab_category_sub_detail_options, :lab_category_sub_details
	end
end