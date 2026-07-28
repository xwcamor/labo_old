class LabCategorySubDetailType < ActiveRecord::Base
  
  has_many :lab_sub_category_details
  
  # Validate
  validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  
  # Audit
  audited
  has_associated_audits

  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end