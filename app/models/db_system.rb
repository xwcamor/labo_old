class DbSystem < ActiveRecord::Base

  # Validate
  validates_uniqueness_of :name 

  # Pagination = 10
  #self.per_page = 10
end
