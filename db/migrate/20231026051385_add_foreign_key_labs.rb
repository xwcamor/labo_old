class AddForeignKeyLabs < ActiveRecord::Migration[7.0]
	def up 
	  add_foreign_key :labs, :lab_category_details
	end
end