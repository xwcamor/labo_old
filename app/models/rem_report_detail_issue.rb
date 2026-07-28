class RemReportDetailIssue < ApplicationRecord
  
  # Model relationships
  belongs_to :rem_report_detail

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :create_email_issue
   
  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 

    def create_email_issue
    	#Send email task to ADMIN USER TO CHECK ISSUE
    	UserManagement::UserMailers.rem_report_issue( 1, self.id ).deliver_now 
    end

end 