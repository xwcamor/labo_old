class LabCategorySubDetailOption < ActiveRecord::Base
  
  belongs_to :lab_category_sub_detail
 
  #accepts_nested_attributes_for :m_label_details, :allow_destroy => true

  # Validate
  #validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end