class ChromatographicalTrapp < ActiveRecord::Base
  establish_connection(:primary2)
  self.table_name = 'tr_app_development.chromatographicals'

  # Model relationships
  #belongs_to :transformer_trapp 
   
  # Validate
  validates :date_rehearsal, presence: { message: "No se encuentra la Fecha ó formato incorrecto." }
  validates_uniqueness_of :date_rehearsal, :scope => [:transformer_id], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."

  # Audit Gem
  audited

  # Method string on action show
  def str_date_rehearsal
    self.date_rehearsal.strftime("%d-%m-%Y")
  end


    
end