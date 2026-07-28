class ImportTransformer < ActiveRecord::Base
 
  #belongs_to :transformer
  #has_many :stock_details
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Validate
  #validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  #audited


  ##########################################
  def self.import(file, customer_id, user_id)
    @errors = []
    @check_file = ImportTransformer.select("file_id").all.last
    @file_num = @check_file.try(:file_id).to_i + 1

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
     

      transformer = ImportTransformer.new( :customer_id => customer_id, :user_id => user_id, :file_id => @file_num,
                      :location    => column1.to_s,          
                      :num_serie   => column2.to_s,
                      :num_tag     => column3.to_s,
                      :num_ten     => column4.to_s,
                      :num_pot     => column5.to_s,
                      :mark        => column6.to_s,
                      :age         => column7,
                      :oil_type    => column8.to_s,
              :transformer_type    => column9.to_s,
          :transformer_oil_mark    => column10.to_s,
                      :oil_qty     => column11,
          :transformer_oil_unit    => column12.to_s,
              :conmutation_type    => column13.to_s,
      :transformer_preservation    => column14.to_s
          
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
      self.was_upload = 0    
    end 
end