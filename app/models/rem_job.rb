class RemJob < ApplicationRecord
  
  # Model relationships
  belongs_to :rem_correlative
  belongs_to :lab_category_detail
  belongs_to :lab_detail
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?
  
  def str_category

  end

  
  # Private Methods
  private
    def save_default_values
      self.task_done = 0 #not ready  
      self.state = 0     #not checked
      self.deleted = 0    
    end 
end
