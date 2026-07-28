#class Country < ApplicationRecord
class Country < Primary2  
  # Model relationships
  has_many :customers
   
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  audited
  
  # Pagination = 10
  self.per_page = 10

  # Method string on action show
  def str_state
    return "Activo"       if deleted == 0
    return "Eliminado"    if deleted == 1
  end

  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
end 
