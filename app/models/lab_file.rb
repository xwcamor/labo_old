class LabFile < ActiveRecord::Base
  
  # Relationships
  has_many :lab_details
  has_many :lab_file_details
  accepts_nested_attributes_for :lab_file_details, :allow_destroy => true

  # Validate
  #validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }
  mount_uploader :name, TxtDataUploader
  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :remove_rows_unsaved
  after_update :remove_rows_unsaved

  after_create :save_strings
  after_update :update_strings

  def save_strings
    if self.name.present?
      @description = self.name.current_path  
      @file_content = File.read(@description)  
      LabFile.where('id = ?',self.id).update_all(description: @file_content)
    end
  end 

  def update_strings
    if self.name.present?
      @description = self.name.current_path  
      @file_content = File.read(@description)  
      LabFile.where('id = ?',self.id).update_all(description: @file_content)
    end
  end 



  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 1    
    end 

    def remove_rows_unsaved
       @remove_query = LabFile.find_by_sql("DELETE FROM lab_file_details where deleted=1")
    end    
end