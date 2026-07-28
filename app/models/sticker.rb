class Sticker < ApplicationRecord

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  audited
  #after_create :generate_code

  # Validate
  # validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."

  # Method string on action show
  def str_date_test
    self.date_test.strftime("%d-%m-%Y %H:%M:%S")
  end

  # Method string on action show
  def str_date_test_small
    self.date_test.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_test_table
    self.date_test.strftime("%Y%m%d")
  end
  
  def str_code
    @qrcode = RQRCode::QRCode.new(self.code)

    # Note: showing with default options specified explicitly
    @svg = @qrcode.as_svg(offset: 0, color: '000' , module_size: 3)

    return @svg.html_safe
  end
 

  def generate_code
    self.code = SecureRandom.hex
    save    
  end  

  def generate_qr_link
    numero_test_full = self.num_test.to_s
    numero_year = numero_test_full.first(4)      
    numero_test = numero_test_full.last(4)  
 
    #puts numero_test
    #puts numero_year

    rem_correlative = RemCorrelative.where("deleted=0 AND num_test = ? AND year_test = ?", numero_test, numero_year) 
    numero = rem_correlative.first.rem_id
    self.code = "https://lab.softwarebu.com/im_management/rems/" + numero.to_s
    save
  end 

  # Private Values
  private
    def save_default_values
      self.deleted = 0    
    end 
 
end
