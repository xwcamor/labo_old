class LabSubDetail < ActiveRecord::Base
  
  # Relationships
  belongs_to :lab_detail
  belongs_to :lab_category_sub_detail

  # Validate
  #validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Pagination = 10
  self.per_page = 10

  def str_two_values
    self.name.gsub('/', '<br><br>'.html_safe)
  end

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end