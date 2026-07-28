class PatronTendence < ActiveRecord::Base
  
  # Relationships
  #belongs_to :lab_detail
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?

  audited

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end