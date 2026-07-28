class LabFileDetail < ActiveRecord::Base
  
  # Relationships
  belongs_to :lab_file

  # Validate
  #validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }
 
  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :update_values_for_furanos
 

  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 0
    end 

    def update_values_for_furanos
       #DONT MOVE FURANOS COLUMN ORDER
       # lab_category_sub_detail_id  = 80,81,82,83,84 IDS FOR FURANO COLUMNS
       @query_update_column_furanos = LabFileDetail.find_by_sql("update lab_file_details SET name = substring_index(name,' ',1) WHERE lab_category_sub_detail_id IN (80,81,82,83,84)")
    end
end