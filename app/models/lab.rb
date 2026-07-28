class Lab < ActiveRecord::Base
  
  # RELATIONSHIPS
  belongs_to :user
  belongs_to :lab_category_detail

  has_many :lab_details
  accepts_nested_attributes_for :lab_details, :allow_destroy => true


  # Validate
  validates_uniqueness_of :date_rehearsal, :scope => [:lab_category_detail_id], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_update :updated_deleted_column
  
  # Audit Registries
  audited
  has_associated_audits

  # Method string on action show
  def str_date_rehearsal
    self.date_rehearsal.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_rehearsal_table
    self.date_rehearsal.strftime("%Y-%m-%d")
  end

  # Method string on action show
  def str_state
    #return "Validado"          if state == 0
    #return "Pendiente Validar" if state == 1
    return "Bloqueado"      if state == 0
    return "Desbloqueado"   if state == 1    
  end

  # Pagination = 10
  self.per_page = 5

  # Private Methods
  private
    def save_default_values
      self.state = 1 
      self.deleted = 0 
    end 

    def updated_deleted_column
      @labs = Lab.where("id = ? AND deleted=1 ",self.id)
      if @labs.size > 0
        @lab_details = LabDetail.where("lab_id = ?",self.id)
        if @lab_details.size > 0 
          @lab_detail_query = LabDetail.where("lab_id = ?",self.id).update_all(deleted: 1)
          @lab_sub_details_query = LabSubDetail.where("lab_detail_id IN (?)", @lab_details.map { |e| e.id }).update_all(deleted: 1)
        end
      end      
    end
end