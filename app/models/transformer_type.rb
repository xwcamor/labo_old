class TransformerType < ActiveRecord::Base

  has_many :transformers

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  # Audit Gem
  audited

  # Method string FOR TR APP 
  def str_transformer_type_trapp
    return "POTENCIA"     if id == 1
    return "DISTRIBUCIÓN" if id == 2
    return "HORNO"        if id == 3
    return "POTENCIA"     if id > 3
  end

  # Method string FOR TR APP 
  def str_transformer_type_id_trapp
    return "1" if id == 1
    return "2" if id == 2
    return "3" if id == 3
    return "1" if id > 3
  end

  
  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
end