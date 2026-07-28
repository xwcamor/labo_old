class LabDetail < ActiveRecord::Base
   
  # Relationships
  belongs_to :user
  belongs_to :lab
  belongs_to :lab_detail_type
  belongs_to :lab_file

  has_many :lab_sub_details
  accepts_nested_attributes_for :lab_sub_details, :allow_destroy => true
  
  audited associated_with: :lab

  # Validate
  validate :duplicated_values_custom_condition_on_create, :on => :create
  validate :duplicated_values_custom_condition_on_update, :on => :update

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :update_rem_jobs 
  after_update :update_rem_jobs 
  after_update :delete_sub_detail_data


  # Validate Duplicated values for Tipo Muestra (2) - CUstom Condition
  def duplicated_values_custom_condition_on_create
    if self.lab_detail_type_id == 2
      @find = LabDetail.joins(:lab).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_details.lab_detail_type_id = 2 AND lab_details.num_test = ? AND labs.lab_category_detail_id = ?",self.num_test, self.lab.lab_category_detail_id)
      if @find.size > 0
        errors.add(:num_test, "Ya existe")
      end
    end
  end

  def duplicated_values_custom_condition_on_update
    if self.num_test_changed?
      @find = LabDetail.joins(:lab).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_details.lab_detail_type_id = 2 AND lab_details.num_test = ? AND labs.lab_category_detail_id = ?",self.num_test, self.lab.lab_category_detail_id)
      if @find.size > 0
        errors.add(:num_test, "Ya existe")
      end
    end
  end

  # Method string on action show
  def str_lab_detail_type
    return "Patrón" if lab_detail_type_id == 1 
    return "Muestra"    if lab_detail_type_id == 2
    return "Duplicado"    if lab_detail_type_id == 3
  end
 
  # Norma y acreditacion
  def norma_y_flag
    sub = lab_sub_details
            .joins(:lab_category_sub_detail)
            .find_by(lab_category_sub_details: { num_pos: 2 })

    return [nil, nil] unless sub

    csd = sub.lab_category_sub_detail

    if csd.lab_category_sub_detail_type_id == 3
      opt = LabCategorySubDetailOption.find_by(id: sub.name)
      return [nil, nil] unless opt

      [opt.name, opt.applicability_flag]
    else
      [sub.name, nil]
    end
  end
 
  # Private Methods
  private
    def save_default_values
      self.deleted = 0    
    end 

    def delete_sub_detail_data
      @lab_details = LabDetail.where("id = ? AND deleted=1",self.id)
      if @lab_details.size > 0 
        @lab_sub_details_query = LabSubDetail.where("lab_detail_id IN (?)", @lab_details.map { |e| e.id }).update_all(deleted: 1)
      end
    end

    def update_rem_jobs
      if self.deleted == 0  
        # No funciona si el usuario crea antes de que registre el ingreso de la muestra
        @lab_detail = LabDetail.find_by_sql(["select lab_details.id, lab_details.num_test, labs.lab_category_detail_id from lab_details INNER JOIN labs ON labs.id = lab_details.lab_id WHERE labs.deleted=0 AND lab_details.deleted=0 AND lab_details.lab_detail_type_id = 2 AND lab_details.num_test = ? AND labs.lab_category_detail_id = #{self.lab.lab_category_detail_id}",self.num_test.strip ])
        
        if @lab_detail.present?
          @lab_detail_id = @lab_detail.first.id 
          @lab_category_detail_id = @lab_detail.first.lab_category_detail_id 
          @num_year = @lab_detail.first.num_test.split('-')[0].strip 
          @num_test = @lab_detail.first.num_test.split('-').last.strip  

          @rem_job = RemJob.where("deleted=0 AND lab_category_detail_id = #{@lab_category_detail_id} AND rem_correlative_id IN ( SELECT id FROM rem_correlatives WHERE deleted=0 AND num_test = '#{@num_test}' AND year_test = '#{@num_year}' )")

          if @rem_job.present?
            @query = RemJob.where("id = ?",@rem_job.first.id).update_all(task_done: 1, lab_detail_id: @lab_detail_id )
          end
        end
        
      else 
        @lab_detail = LabDetail.find_by_sql(["select lab_details.id, lab_details.num_test, labs.lab_category_detail_id from lab_details INNER JOIN labs ON labs.id = lab_details.lab_id WHERE labs.deleted=0 AND lab_details.deleted=1 AND lab_details.lab_detail_type_id = 2 AND lab_details.num_test = ? AND labs.lab_category_detail_id = #{self.lab.lab_category_detail_id}",self.num_test.strip ])
        if @lab_detail.present?
          @lab_category_detail_id = @lab_detail.first.lab_category_detail_id           
          @num_year = @lab_detail.first.num_test.split('-')[0].strip 
          @num_test = @lab_detail.first.num_test.split('-').last.strip  
                    
          @rem_job = RemJob.where("deleted=0 AND lab_category_detail_id = #{@lab_category_detail_id} AND rem_correlative_id IN ( SELECT id FROM rem_correlatives WHERE deleted=0 AND num_test = '#{@num_test}' AND year_test = '#{@num_year}' )")

          if @rem_job.present?
            @query = RemJob.where("id = ?",@rem_job.first.id).update_all(task_done: 0, lab_detail_id: nil )
          end
        end  
          
      end
    end

end