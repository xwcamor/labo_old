class LabCategorySubDetail < ActiveRecord::Base
  
  # Relationships
  belongs_to :lab_category_detail
  belongs_to :lab_category_sub_detail_type

  has_many :lab_category_sub_detail_options
  
  accepts_nested_attributes_for :lab_category_sub_detail_options, :allow_destroy => true

  # Validate
  #validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Audit
  audited associated_with: :lab_category_detail
  audited associated_with: :lab_category_sub_detail_type

  # Method string on action show
  def str_has_calculation
    return "No"  if is_blur == 0
    return "Si"  if is_blur == 1
  end

  # Method string on action show
  def str_reuse
    return "No"  if is_reuse == 0
    return "Si"  if is_reuse == 1
  end

  # Method string on action show
  def str_blocked
    return "No"  if is_blocked == 0
    return "Si"  if is_blocked == 1
  end

  # Method string on action show
  def str_required
    return "No"  if is_required == 0
    return "Si"  if is_required == 1
  end

  # Method string on action show
  def str_report
    return "No"  if report_use == 0
    return "Si"  if report_use == 1
  end

  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 
end