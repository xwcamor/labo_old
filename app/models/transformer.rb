class Transformer < ActiveRecord::Base

  belongs_to :customer
  belongs_to :transformer_type
  belongs_to :mark
  belongs_to :conmutation_type
  belongs_to :transformer_preservation
  belongs_to :transformer_point
  belongs_to :oil_type
  belongs_to :transformer_oil_mark
  belongs_to :transformer_oil_unit

  #has_many :rim_details
  has_many :rem_reports
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  #old
  #validates_uniqueness_of :num_serie, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro ya existe."
  
  #new
  validates_uniqueness_of :num_tag, :scope => [:num_serie], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El nª tag se encuentra en uso."

 
 # validates_presence_of  :location,:num_tag,:num_ten,:num_pot,:mark_id,:age,:oil_type_id,:transformer_type_id,:transformer_oil_mark_id,:oil_qty,:transformer_oil_unit_id,:conmutation_type_id,:transformer_preservation_id, :message => "El registro no puede estar vacio."

  # Audit Gem
  audited

  ##########################################
  def self.import(file, customer_id)
    @errors = []
 
    spreadsheet = open_spreadsheet(file)
    (2..spreadsheet.last_row).each do |i| # 2 = empieza por la segunda fila
      column1 = spreadsheet.cell(i,'A')   # i = columna
      column2 = spreadsheet.cell(i,'B')
      column3 = spreadsheet.cell(i,'C')
      column4 = spreadsheet.cell(i,'D')
      column5 = spreadsheet.cell(i,'E')
      column6 = spreadsheet.cell(i,'F')
      column7 = spreadsheet.cell(i,'G')
      column8 = spreadsheet.cell(i,'H')
      column9 = spreadsheet.cell(i,'I')
      column10 =spreadsheet.cell(i,'J')
      column11 =spreadsheet.cell(i,'K')
      column12 =spreadsheet.cell(i,'L')
      column13 =spreadsheet.cell(i,'M')
      column14 =spreadsheet.cell(i,'N')
      
      customer = Customer.find(customer_id)
      mark = Mark.find_by_name(column6)
      oil_type =  OilType.find_by_name(column8)
      transformer_type = TransformerType.find_by_name(column9)      
      transformer_oil_mark = TransformerOilMark.find_by_name(column10)
      transformer_oil_unit = TransformerOilUnit.find_by_name(column12)      
      conmutation_type = ConmutationType.find_by_name(column13)
      transformer_preservation = TransformerPreservation.find_by_name(column14)

      transformer = Transformer.new( :customer_id => customer.id,
                      :location    => column1,          
                      :num_serie   => column2,
                      :num_tag     => column3,
                      :num_ten     => column4,
                      :num_pot     => column5,
                      :mark_id     => mark.id,
                      :age         => column7.to_i,
                      :oil_type_id => oil_type.id,
              :transformer_type_id => transformer_type.id,         
          :transformer_oil_mark_id => transformer_oil_mark.id,
                          :oil_qty => column11,
          :transformer_oil_unit_id => transformer_oil_unit.id,                         
              :conmutation_type_id => conmutation_type.id,
      :transformer_preservation_id => transformer_preservation.id
          
      )
      if transformer.save
        # stuff to do on successful save 
      else
        transformer.errors.full_messages.each do |message|
          @errors << "La información de la línea #{i}, <strong>columna #{message}</strong>".html_safe
        end
      end
            
    end  
    @errors #  <- need to return the @errors array     
  end

  ########################################

  def self.open_spreadsheet(file)
    case File.extname(file.original_filename)
    when ".csv" then  Roo::CSV.new(file.path, csv_options: {encoding: "iso-8859-1:utf-8"})
    when ".xls" then  Roo::Excel.new(file.path, packed: false, file_warning: :ignore)
    when ".xlsx" then Roo::Excelx.new(file.path, packed: false, file_warning: :ignore)
    else raise "Tipo de archivo desconocido: #{file.original_filename}"
    end
  end


  
  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
end