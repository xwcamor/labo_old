class RemTask < ActiveRecord::Base
  
  # Model relationships
  belongs_to :rem_correlative
  belongs_to :lab_category_detail
  belongs_to :lab_detail


end