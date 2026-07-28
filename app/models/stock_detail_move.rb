class StockDetailMove < ActiveRecord::Base
 
  belongs_to :stock_detail
  belongs_to :stock


  has_many :stock_detail_returns
  accepts_nested_attributes_for :stock_detail_returns, :allow_destroy => true

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  #validates_uniqueness_of :code, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  #audited

  # Method string on action show
  #def str_state
  #  return "En Préstamo" if is_loan == true
  #  return "Devuelto"  if is_loan == false
  #end
   
  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
end