class TransformerPreservation < ActiveRecord::Base

  has_many :transformers

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
 audited


  # Method string on action show FOR TRAPP
  def str_name_trapp
    return "Conservador con membrana"           if id == 1
    return "Tanque sellado con nitrogeno."      if id == 2
    return "Conservador con respiración libre." if id == 3
    return "-"                                  if id == 4
  end

  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
end