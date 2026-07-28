class TransformerTrapp < ActiveRecord::Base
  establish_connection(:primary2)
  self.table_name = 'tr_app_development.transformers'
  
  #has_many :chromatographical
  
  validates_uniqueness_of :num_tag, :scope => [:num_serie], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El nª tag se encuentra en uso."

  # Audit Gem
  audited  
end