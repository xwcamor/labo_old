class RemReport < ApplicationRecord
  

  # Model relationships
  belongs_to :rem_correlative
  belongs_to :transformer
  belongs_to :sampler
  belongs_to :rem_report_reason
  belongs_to :transformer_oil_unit
  belongs_to :mark
  belongs_to :transformer_type
  belongs_to :transformer_oil_mark
  belongs_to :oil_type
  belongs_to :conmutation_type
  belongs_to :transformer_preservation
  belongs_to :transformer_point
  belongs_to :rem_signature

 
  has_many   :rem_report_details
  accepts_nested_attributes_for :rem_report_details, :allow_destroy => true  
 
  # Audit Gem
  audited associated_with: :rem_correlative

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  before_create :set_num_report

  after_update :set_auto_lock_registry
  after_update :refresh_orientation_fiqui_values
  after_update :refresh_orientation_croma_values
  #after_update :refresh_orientation_pcb_values

  # Validations
  validates_uniqueness_of :num_report, :scope => [:transformer_id], conditions: -> { where(deleted: 0, type_report: 0 ) }, :case_sensitive => false,:message => "El registro se encuentra en uso."
  #validates :type_report, presence: true
  #validate :validate_principal_report, on: :create

  # Method string on action show
  def autodetect_tests_active
    # FIND REPORT
    rem_report = RemReport.find(self.id)
    # FIND REPORT DETAILS
    rem_report_detail = RemReportDetail.find_by(rem_report_id: rem_report.id)
    
    # FIND ACTIVE TESTS
    rem_report_detail.autodiagnostic_cromas   if rem_report_detail.cro_display == 1
    #comment_cromas = rem_report_detail.diagnostic_cromas
  end

  # Method string on action show
  def str_state
    return "Entregado" if state == 0
    return "Generado"  if state == 1
  end

  # Method string on action show
  def str_state_alert
    return "<span class='badge bg-success' title='Pendiente'>Entregado</span>".html_safe if state == 0
    return "<span class='badge bg-danger' title='Pendiente'>Generado</span>".html_safe  if state == 1
  end

  # Method string on action show
  def str_operation
    return "No " if operation == 0
    return "Si"  if operation == 1
    return "-"   if operation == 2
  end

  # Method string on action show
  def str_type_report
    return "Principal"  if type_report == 0
    return "Adicional"  if type_report == 1
  end

  # Method string on action show
  def str_date_rec
    self.date_rec.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_rec_table
    self.date_rec.strftime("%Y-%m-%d")
  end

  def str_date_emi
    self.date_emi.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_emi_table
    self.date_emi.strftime("%Y-%m-%d")
  end

  def str_date_ent
    self.date_ent.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_ent_table
    self.date_ent.strftime("%Y-%m-%d")
  end

  def str_date_pue
    self.date_pue.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_pue_table
    self.date_pue.strftime("%Y-%m-%d")
  end

  def str_date_mue
    self.date_mue.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_date_mue_table
    self.date_mue.strftime("%Y-%m-%d")
  end

 # Definir el rango aceptable para el OTD (en días)
  ACCEPTABLE_OTD_DAYS = 5
  ACCEPTABLE_ISSUE_DAYS = 2
  ACCEPTABLE_DELIVERY_DAYS = 3

  def otd
    calculate_days_between(date_rec, date_ent)
  end

  def time_to_issue
    calculate_days_between(date_rec, date_emi)
  end

  def time_to_delivery
    calculate_days_between(date_emi, date_ent)
  end

  def otd_correct?
    otd <= ACCEPTABLE_OTD_DAYS if otd
  end

  def issue_time_correct?
    time_to_issue <= ACCEPTABLE_ISSUE_DAYS if time_to_issue
  end

  def delivery_time_correct?
    time_to_delivery <= ACCEPTABLE_DELIVERY_DAYS if time_to_delivery
  end
  
  # Private Methods
  private

    def calculate_days_between(start_date, end_date)
      return nil unless start_date && end_date
      (end_date - start_date).to_i
    end

    
    def save_default_values
      #self.rem_signature_id = 1    
      self.state = 1    
      self.deleted = 0    
    end 

    def set_auto_lock_registry
      @signature = self.rem_signature_id
      @state = self.state
 
      #state = 1 bloqueado
     
        if @signature.to_i > 0 
          RemReport.where("id = ?",self.id).update_all(state:  0 )
        end
      
    end    

    # UPDATE Values for Fiquis
    def refresh_orientation_fiqui_values
      @transformer_type_id = self.transformer_type_id
      puts  @transformer_type_id

      @transformer_oil_type_id = self.oil_type_id
      puts @transformer_oil_type_id  

      @transformer_type_id = self.transformer_type_id
      puts @transformer_type_id 

      @num_ten_info = self.num_ten.split('/').map(&:to_f).max 
      @num_ten = @num_ten_info.to_i
      puts @num_ten 

      @num_pot_info = self.num_pot.split('/').map(&:to_f).max 
      @num_pot = @num_pot_info.to_i
      puts @num_pot       

      @rem_report_detail = RemReportDetail.find_by(rem_report_id: self.id)
      @rem_report_detail_id = @rem_report_detail.id
      puts @rem_report_detail_id    

  
      #NORM FOR OIL_TYPE = MINERAL
      if self.oil_type_id == 1 or  self.oil_type_id == 2 or self.oil_type_id == 3 or self.oil_type_id == 8
        update_norms = RemReportDetail.update(@rem_report_detail_id,
            fiq_norm_id: 1, # IEEE C57.106-2015
            cro_norm_id: 2, # IEC 60599-2022
            pcb_norm_id: 3,
            dbd_norm_id: 3,
            inh_norm_id: 10,
            pol_norm_id: 4
            )   
      # NORM FOR OIL_TYPE = SILICONA
      elsif self.oil_type_id == 4
        update_norms = RemReportDetail.update(@rem_report_detail_id,
            fiq_norm_id: 5, # IEEE C57.111-1989(R2009),
            cro_norm_id: 6, # IEEE Std C57.146-2005
            pcb_norm_id: 3,
            dbd_norm_id: 3,
            inh_norm_id: 10,
            pol_norm_id: 4
            )   
      # NORM FOR OIL_TYPE = SINTETICO
      elsif self.oil_type_id == 7
        update_norms = RemReportDetail.update(@rem_report_detail_id,
            fiq_norm_id: 12, # IEC 610203-2025
            cro_norm_id: 8, # IEEE Std C57.155-2014
            pcb_norm_id: 3,
            dbd_norm_id: 3,
            inh_norm_id: 10,
            pol_norm_id: 4
            )   
      # NORM FOR OIL_TYPE = VEGETAL
      elsif self.oil_type_id == 5 or self.oil_type_id == 6 or self.oil_type_id == 9
        update_norms = RemReportDetail.update(@rem_report_detail_id,
            fiq_norm_id: 12, # IEC 610203-2025
            cro_norm_id: 8, # IEEE Std C57.155-2014
            pcb_norm_id: 3,
            dbd_norm_id: 3,
            inh_norm_id: 10,
            pol_norm_id: 4
            )                                   
      end


      # SEARCH CONMUTADOR
      if @transformer_type_id.to_i == 10
        # CONDITIONS FOR CONMUTADOR <= 69 USADO
        if @num_ten <= 69
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
            aci_ori:   "0.20 - máximo",
            f25_ori:   "-",
            f90_ori:   "-",
            f100_ori:  "-",
            rig_ori:   "35.0 - mínimo",
            rigep_ori: "25.0 - mínimo",
            ten_ori:   "25.0 - mínimo",
            agu_ori:   "30.0 - máximo",
            col_ori:   "2.0 - máximo",
            con_ori:   "-",
            den_ori:   "-"
            )
        # CONDITIONS FOR CONMUTADOR < 69 USADO
        else
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
            aci_ori:   "0.20 - máximo",
            f25_ori:   "-",
            f90_ori:   "-",
            f100_ori:  "-",
            rig_ori:   "45.0 - mínimo",
            rigep_ori: "25.0 - mínimo",
            ten_ori:   "25.0 - mínimo",
            agu_ori:   "25.0 - máximo",
            col_ori:   "2.0 - máximo",
            con_ori:   "-",
            den_ori:   "-"
            )        
        end
       
      else
        if @transformer_type_id.to_i < 12 or
           @transformer_type_id.to_i == 13
 
          # SEARCH MINERAL
          if @transformer_oil_type_id.to_i == 1
            # CONDITIONS FOR < 69 MINERAL EN SERVICIO
            if @num_ten <= 69
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                aci_ori:   "0.20 - máximo",
                f25_ori:   "0.50 - máximo",
                f90_ori:   "-",
                f100_ori:  "5.0 - máximo",
                rig_ori:   "40.0 - mínimo",
                rigep_ori: "-",
                ten_ori:   "25.0 - mínimo",
                agu_ori:   "35.0 - máximo",
                col_ori:   "-",
                con_ori:   "Brillante y Claro",
                den_ori:   "-"
              )
            # CONDITIONS FOR < 69 MINERAL EN SERVICIO
            elsif @num_ten > 69 && @num_ten < 230
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  aci_ori:   "0.15 - máximo",
                  f25_ori:   "0.50 - máximo",
                  f90_ori:   "-",
                  f100_ori:  "5.0 - máximo",
                  rig_ori:   "47.0 - mínimo",
                  rigep_ori: "-",
                  ten_ori:   "30.0 - mínimo",
                  agu_ori:   "25.0 - máximo",
                  col_ori:   "-",
                  con_ori:   "Brillante y Claro",
                  den_ori:   "-"
              )              
            # CONDITIONS FOR < 69 MINERAL EN SERVICIO  
            elsif @num_ten >= 230
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  aci_ori:   "0.10 - máximo",
                  f25_ori:   "0.50 - máximo",
                  f90_ori:   "-",
                  f100_ori:  "5.0 - máximo",
                  rig_ori:   "50.0 - mínimo",
                  rigep_ori: "-",
                  ten_ori:   "32.0 - mínimo",
                  agu_ori:   "20.0 - máximo",
                  col_ori:   "-",
                  con_ori:   "Brillante y Claro",
                  den_ori:   "-"
              )                
            end            
         
          # SEARCH SILICONA
          elsif @transformer_oil_type_id.to_i == 4
            # CONDITIONS FOR SILICONA USADO
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
              aci_ori:   "0.20 - máximo",
              f25_ori:   "0.20 - máximo",
              f90_ori:   "-",
              f100_ori:  "-",
              rig_ori:   "-",
              rigep_ori: "25.0 - mínimo",
              ten_ori:   "-",
              agu_ori:   "100 - máximo",
              col_ori:   "-",
              con_ori:   "Claro y libre de partículas",
              den_ori:   "-"
            )
         
          # SEARCH ESTER VEGETAL Y ESTER SINTETICO
          elsif @transformer_oil_type_id.to_i == 5 or @transformer_oil_type_id.to_i == 7
            # CONDITIONS FOR < 72.5 VEGETAL EN SERVICIO
            if @num_ten <= 72.5
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                aci_ori:   "0.50 - máximo",
                f25_ori:   "-",
                f90_ori:   "0.15 - máximo",
                f100_ori:  "-",
                rig_ori:   "40.0 - mínimo",
                rigep_ori: "-",
                ten_ori:   "22.0 - mínimo",
                agu_ori:   "200.0 - máximo",
                col_ori:   "2.0 - máximo",
                con_ori:   "Claro libre de sedimentos",
                den_ori:   "-"
              )
            # CONDITIONS FOR > 72.5 VEGETAL EN SERVICIO
            elsif @num_ten > 72.5 && @num_ten < 170
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                aci_ori:   "0.50 - máximo",
                f25_ori:   "-",
                f90_ori:   "0.15 - máximo",
                f100_ori:  "-",
                rig_ori:   "50.0 - mínimo",
                rigep_ori: "-",
                ten_ori:   "22.0 - mínimo",
                agu_ori:   "150.0 - máximo",
                col_ori:   "2.0 - máximo",
                con_ori:   "Claro libre de sedimentos",
                den_ori:   "-"
              )           
            # CONDITIONS FOR < 69 VEGETAL EN SERVICIO  
            elsif @num_ten >= 170
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                aci_ori:   "0.15 - máximo",
                f25_ori:   "-",
                f90_ori:   "0.15 - máximo",
                f100_ori:  "-",
                rig_ori:   "60.0 - mínimo",
                rigep_ori: "-",
                ten_ori:   "22.0 - mínimo",
                agu_ori:   "100.0 - máximo",
                col_ori:   "2.0 - máximo",
                con_ori:   "Claro libre de sedimentos",
                den_ori:   "-"
              )               
            end           
          # ELSE SIN VALOR
          else
          # CONDITIONS FOR OTHERS CUIDADOOO COMENTAR DE NUEVO EN ERRROR
           update_orientations = RemReportDetail.update(@rem_report_detail_id,
               aci_ori:   "-",
               f25_ori:   "-",
               f90_ori:   "-",
               f100_ori:  "-",
               rig_ori:   "-",
               rigep_ori: "-",
               ten_ori:   "-",
               agu_ori:   "-",
               col_ori:   "-",
               con_ori:   "-",
               den_ori:   "-"
           )
          end
        else
          # CONDITIONS FOR OTHERS
          update_orientations = RemReportDetail.update(@rem_report_detail_id,
              aci_ori:   "-",
              f25_ori:   "-",
              f90_ori:   "-",
              f100_ori:  "-",
              rig_ori:   "-",
              rigep_ori: "-",
              ten_ori:   "-",
              agu_ori:   "-",
              col_ori:   "-",
              con_ori:   "-",
              den_ori:   "-"
          )        
        end
      end
    end

    # UPDATE Values for Cromas
    def refresh_orientation_croma_values

      @transformer_type_id = self.transformer_type_id
      puts  @transformer_type_id

      @transformer_oil_type_id = self.oil_type_id
      puts @transformer_oil_type_id  

      @transformer_type_id = self.transformer_type_id
      puts @transformer_type_id 

      @num_ten_info = self.num_ten.split('/').map(&:to_f).max 
      @num_ten = @num_ten_info.to_i
      puts @num_ten 

      @num_pot_info = self.num_pot.split('/').map(&:to_f).max 
      @num_pot = @num_pot_info.to_i
      puts @num_pot       

      @rem_report_detail = RemReportDetail.find_by(rem_report_id: self.id)
      @rem_report_detail_id = @rem_report_detail.id
      puts @rem_report_detail_id         


      #NORM FOR OIL_TYPE = MINERAL
      if self.oil_type_id == 1 or  self.oil_type_id == 2 or self.oil_type_id == 3 or self.oil_type_id == 8
        update_norms = RemReportDetail.update(@rem_report_detail_id,
            fiq_norm_id: 1,
            cro_norm_id: 2,
            pcb_norm_id: 3,
            dbd_norm_id: 3,
            inh_norm_id: 10,
            pol_norm_id: 4
            )   
      end
      

      # SEARCH CONMUTADOR
      if @transformer_type_id.to_i == 10
        # CONDITIONS FOR CONMUTADOR USADO
        update_orientations = RemReportDetail.update(@rem_report_detail_id,
            cro_ori:    "-",
            cro2_ori:   "-",
            cro3_ori:   "-",
            cro4_ori:   "-",
            cro5_ori:   "-",
            cro6_ori:   "-",
            cro7_ori:   "-",
            cro8_ori:   "-",
            cro9_ori:   "-"
        )       

      # SEARCH REACTOR
      elsif @transformer_type_id.to_i == 11
        # SEARCH MINERAL
        if @transformer_oil_type_id.to_i == 1
          update_orientations = RemReportDetail.update(@rem_report_detail_id,
            cro_ori:    "150 - máximo",
            cro2_ori:   "-",
            cro3_ori:   "-",
            cro4_ori:   "130 - máximo",
            cro5_ori:   "600 - máximo",
            cro6_ori:   "14000 - máximo",
            cro7_ori:   "280 - máximo",
            cro8_ori:   "90 - máximo",
            cro9_ori:   "20 - máximo"
          )     
        else
          update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "-",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "-",
                cro5_ori:   "-",
                cro6_ori:   "-",
                cro7_ori:   "-",
                cro8_ori:   "-",
                cro9_ori:   "-"
          )              
        end            

      else
        if @transformer_type_id.to_i < 10 or
           @transformer_type_id.to_i == 13

          # SEARCH MINERAL
          if @transformer_oil_type_id.to_i == 1
            # CONDITIONS FOR MINERAL DISTRIBUCION
            if @transformer_type_id.to_i == 2
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "100 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "50 - máximo",
                  cro5_ori:   "200 - máximo",
                  cro6_ori:   "5000 - máximo",
                  cro7_ori:   "50 - máximo",
                  cro8_ori:   "50 - máximo",
                  cro9_ori:   "5 - máximo"
              )              
            # CONDITIONS FOR MINERAL POTENCIA
            elsif @transformer_type_id.to_i == 1
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "150 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "130 - máximo",
                  cro5_ori:   "600 - máximo",
                  cro6_ori:   "14000 - máximo",
                  cro7_ori:   "280 - máximo",
                  cro8_ori:   "90 - máximo",
                  cro9_ori:   "20 - máximo"
              )     
             
            # CONDITIONS FOR MINERAL HORNO
            elsif @transformer_type_id.to_i == 3
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "200 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "150 - máximo",
                  cro5_ori:   "800 - máximo",
                  cro6_ori:   "6000 - máximo",
                  cro7_ori:   "200 - máximo",
                  cro8_ori:   "150 - máximo",
                  cro9_ori:   "-"
              )  #####REVISAR **

            # CONDITIONS FOR MINERAL DE CORRIENTE
            elsif @transformer_type_id.to_i == 4
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "300 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "120 - máximo",
                  cro5_ori:   "1100 - máximo",
                  cro6_ori:   "4000 - máximo",
                  cro7_ori:   "40 - máximo",
                  cro8_ori:   "130 - máximo",
                  cro9_ori:   "5 - máximo"
              )    

            # CONDITIONS FOR MINERAL DE VOLTAJE
            elsif @transformer_type_id.to_i == 5
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "1000 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "-",
                  cro5_ori:   "-",
                  cro6_ori:   "-",
                  cro7_ori:   "30 - máximo",
                  cro8_ori:   "-",
                  cro9_ori:   "16"
              )    

            # CONDITIONS FOR MINERAL INSTRUMENTO
            elsif @transformer_type_id.to_i == 6
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "300 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "30 - máximo",
                  cro5_ori:   "300 - máximo",
                  cro6_ori:   "900 - máximo",
                  cro7_ori:   "10 - máximo",
                  cro8_ori:   "50 - máximo",
                  cro9_ori:   "2 - máximo"
              )   
            # CONDITIONS FOR MINERAL BUSHING
            elsif @transformer_type_id.to_i == 7
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "392 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "216 - máximo",
                  cro5_ori:   "927 - máximo",
                  cro6_ori:   "11578 - máximo",
                  cro7_ori:   "70 - máximo",
                  cro8_ori:   "121 - máximo",
                  cro9_ori:   "5 - máximo"
              )  
            # CONDITIONS FOR MINERAL CABLES
            elsif @transformer_type_id.to_i == 8
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                  cro_ori:    "500 - máximo",
                  cro2_ori:   "-",
                  cro3_ori:   "-",
                  cro4_ori:   "30 - máximo",
                  cro5_ori:   "100 - máximo",
                  cro6_ori:   "500 - máximo",
                  cro7_ori:   "20 - máximo",
                  cro8_ori:   "25 - máximo",
                  cro9_ori:   "10 - máximo"
              )  
            # CONDITIONS FOR MINERAL INTERRUPTOR
            elsif @transformer_type_id.to_i == 9
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "-",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "-",
                cro5_ori:   "-",
                cro6_ori:   "-",
                cro7_ori:   "-",
                cro8_ori:   "-",
                cro9_ori:   "-"
              )          

            else
              update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "-",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "-",
                cro5_ori:   "-",
                cro6_ori:   "-",
                cro7_ori:   "-",
                cro8_ori:   "-",
                cro9_ori:   "-"
              )              
            end            
         
          # SEARCH SILICONA
          elsif @transformer_oil_type_id.to_i == 4
            # CONDITIONS FOR SILICONA  
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "200 - máximo",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "100 - máximo",
                cro5_ori:   "3000 - máximo",
                cro6_ori:   "30000 - máximo",
                cro7_ori:   "30 - máximo",
                cro8_ori:   "30 - máximo",
                cro9_ori:   "1 - máximo"
            )    
         
          # SEARCH MIDEL
          elsif @transformer_oil_type_id.to_i == 7
            # CONDITIONS FOR MIDEL 
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "64 - máximo",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "104 - máximo",
                cro5_ori:   "1344 - máximo",
                cro6_ori:   "-",
                cro7_ori:   "150 - máximo",
                cro8_ori:   "124 - máximo",
                cro9_ori:   "13 - máximo"
            )   
          
          # SEARCH VEGETAL - SOYA
          elsif @transformer_oil_type_id.to_i == 5
            # CONDITIONS FOR SOYA 
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "112 - máximo",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "20 - máximo",
                cro5_ori:   "161 - máximo",
                cro6_ori:   "-",
                cro7_ori:   "18 - máximo",
                cro8_ori:   "232 - máximo",
                cro9_ori:   "1 - máximo"
            )  
         
          # SEARCH VEGETAL - GIRASOL
          elsif @transformer_oil_type_id.to_i == 6
            # CONDITIONS FOR GIRASOL 
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
                cro_ori:    "35 - máximo",
                cro2_ori:   "-",
                cro3_ori:   "-",
                cro4_ori:   "25 - máximo",
                cro5_ori:   "497 - máximo",
                cro6_ori:   "-",
                cro7_ori:   "16 - máximo",
                cro8_ori:   "58 - máximo",
                cro9_ori:   "0 - máximo"
            )           
         
          # ELSE SIN VALOR
          else
            # CONDITIONS FOR OTHERS CUIDADOOO COMENTAR DE NUEVO EN ERRROR
            update_orientations = RemReportDetail.update(@rem_report_detail_id,
               cro_ori:    "-",
               cro2_ori:   "-",
               cro3_ori:   "-",
               cro4_ori:   "-",
               cro5_ori:   "-",
               cro6_ori:   "-",
               cro7_ori:   "-",
               cro8_ori:   "-",
               cro9_ori:   "-"
            )
          end
        else
          # CONDITIONS FOR OTHERS
          update_orientations = RemReportDetail.update(@rem_report_detail_id,
            cro_ori:    "-",
            cro2_ori:   "-",
            cro3_ori:   "-",
            cro4_ori:   "-",
            cro5_ori:   "-",
            cro6_ori:   "-",
            cro7_ori:   "-",
            cro8_ori:   "-",
            cro9_ori:   "-"
          )
        end
      end
    end



    def set_num_report
      current_year = DateTime.now.year

      RemReport.transaction do
        last_report = RemReport.where(deleted: 0, num_report_year: current_year).order(:num_report_small).last

        if last_report.nil?
          self.num_report_small = 1
        else
          self.num_report_small = last_report.num_report_small + 1
        end

        self.num_report_year = current_year
        self.num_report = "REP-LAB-#{current_year}-#{format('%04i', self.num_report_small)}"
      end
    end

    def validate_principal_report
      if type_report == 0 && RemReport.exists?(deleted: 0, num_report_year: DateTime.now.year, type_report: 0)
        errors.add(:type_report, "Ya existe un reporte principal para el año actual")
      end
    end

   


end 