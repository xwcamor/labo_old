class StockDetail < ActiveRecord::Base
 
  belongs_to :stock
  
  has_many :stock_detail_moves
  accepts_nested_attributes_for :stock_detail_moves, :allow_destroy => true

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  #validates_uniqueness_of :code, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  audited

  # Method string on action show
  def str_state
    return "En Préstamo" if is_loan == true
    return "Devuelto"  if is_loan == false
  end

  # Method string on action show
  def str_date_loan
    self.date_loan.strftime("%d-%m-%Y")
  end


  # Method string on action show
  def count_stock_detail_moves
    self.stock_detail_moves.sum(:qty)
  end

  # Method string on action show
  def count_stock_detail_returns
    #self.stock_detail_moves.stock_detail_returns.sum(:qty_return)
    self.stock_detail_moves.map { |page| page.stock_detail_returns.sum(:qty_return)}.sum
  end

   
  # Private Values
  private
    def save_default_values
      self.deleted = 0    
      self.is_loan = true   
    end 
end