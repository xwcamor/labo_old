#class Customer < ActiveRecord::Base
class Customer < Primary2

  belongs_to :country

  has_many :rems
  has_many :transformers
  
  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :create_customer_location_and_customer_area

  # Validate
  validates_uniqueness_of :num_doc, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  # Audit
  audited
 
  def country_name
    self.country.name 
  end 

  # Private Values
  private
    def save_default_values
      self.db_system_id = 2
      self.deleted = 0    
    end 

    def create_customer_location_and_customer_area
      customer_location = CustomerLocation.create(:deleted=> 0 ,:name => '-', :customer_id => self.id)
      customer_area = CustomerArea.create(:deleted=> 0 ,:name => '-', :customer_id => self.id, :customer_location_id => customer_location.id)
    end
      
end