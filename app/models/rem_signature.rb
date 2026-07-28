class RemSignature < ActiveRecord::Base

  # Model relationships
  has_many :rem_reports
  mount_uploader :signature, AvatarUploader

  # Validate
  validates_uniqueness_of :name,:uniqueness => { :case_sensitive => false,:message => "Ya se encuentra en uso" }

  # Actions using private
  before_save :save_default_values, :if => :new_record?

  # Audit Registries
  audited

  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end  
end
