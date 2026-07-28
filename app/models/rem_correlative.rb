class RemCorrelative < ApplicationRecord
  
  # Model relationships
  belongs_to :rem
  belongs_to :transformer

  has_many :rem_reports


  has_many :rem_jobs, dependent: :destroy
  has_many :lab_category_details, through: :rem_jobs

  accepts_nested_attributes_for :rem_jobs, allow_destroy: true
   

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :generate_rem_jobs

  after_update :update_data_columns
  
  #validates_uniqueness_of :num_test, :scope => [:rem_id], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro ya existe."

  # Audit Gem
  audited

  # Method display full_name
  def str_correlative_number
    @format = sprintf '%04d', self.num_test
    self.year_test.to_s  + "-" + @format.to_s#self.num_test.to_s
   #sprintf '%02d', 1
  end 

  def str_created_at
    self.created_at.strftime("%d-%m-%Y")
  end

  def str_date_urgent
    self.date_urgent.strftime("%d-%m-%Y")
  end

  # Private Methods
  private
    def save_default_values
      self.pending_tr = 1
      self.pending_tk = 1
      self.pending_va = 1
      self.deleted = 0    
      self.is_urgent = 0  
    end 

    def update_data_columns
      #update column: pending_tr
      if self.transformer_id.nil? 
        RemCorrelative.where("id = ?",self.id).update_all(pending_tr: 1) 
      else  
        RemCorrelative.where("id = ?",self.id).update_all(pending_tr: 0) 
      end
      
      #update column: pending_tk
      if self.rem_jobs.where("deleted=0 AND state=1").exists? 
        RemCorrelative.where("id = ?",self.id).update_all(pending_tk: 0) 
      else
        RemCorrelative.where("id = ?",self.id).update_all(pending_tk: 1)
      end

    end


    def generate_rem_jobs
      @rem = Rem.find(self.rem_id)
       
      @list_tests =  LabCategoryDetail.where("deleted=0").order("num_pos ASC")

      @list_tests.each do |lab_category_detail|
        RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: lab_category_detail.id )
      end  

      # if @rem.num_fiq.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 1 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 2 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 26 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 3 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 4 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 27 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 5 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 6 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 7 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 8 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 9 )
      # end

      # if @rem.num_cro.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 10 )
      # end

      # if @rem.num_pcb.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 11 )
      # end

      # if @rem.num_fur.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 12 )
      # end

      # if @rem.num_azu.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 13 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 14 )
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 15 )
      # end

      # if @rem.num_pol.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 16 )
      # end

      # if @rem.num_vis.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 17 )
      # end

      # if @rem.num_par.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 18 )
      # end

      # if @rem.num_met.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 19 )
      # end

      # if @rem.num_inh.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 20 )
      # end

      # if @rem.num_dbd.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 21 )
      # end            

      # if @rem.num_sed.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 22 )
      # end   

      # if @rem.num_flu.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 23 )
      # end   

      # if @rem.num_inf.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 24 )
      # end  

      # if @rem.num_pas.to_i > 0 
      #   RemJob.create!(rem_correlative_id: self.id ,lab_category_detail_id: 25 )
      # end        

    end     
end
