class LabDetailType < ActiveRecord::Base
  
  # Relationships
  has_many :lab_details

  # Validate
  validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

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