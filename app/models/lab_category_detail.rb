class LabCategoryDetail < ActiveRecord::Base
  
  belongs_to :lab_category_detail_type

  has_many :labs
  has_many :lab_category_sub_details  
  has_many :rem_jobs
  
  accepts_nested_attributes_for :lab_category_sub_details, :allow_destroy => true
  
  # Validate
  validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  
  # Audit
  audited associated_with: :lab_category_detail_type

  # Method string on action show
  def str_grouped
    return "No"  if is_grouped == 0
    return "Si"  if is_grouped == 1
  end


  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end