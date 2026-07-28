class Profile < ActiveRecord::Base

  # Model relationships
  has_many :users
  has_many :profile_accesses
 
  # Validate
  validates :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Pagination = 10
 # self.per_page = 10
end
