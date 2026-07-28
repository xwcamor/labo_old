class RemReportDetail < ActiveRecord::Base

  belongs_to :rem_report
  #belongs_to :lab_detail
  #belongs_to :lab_category_detail
  belongs_to :norm


  belongs_to :aci_lab_detail  , class_name: "LabDetail", foreign_key: "aci_lab_detail_id"
  belongs_to :f25_lab_detail  , class_name: "LabDetail", foreign_key: "f25_lab_detail_id"
  belongs_to :f90_lab_detail  , class_name: "LabDetail", foreign_key: "f90_lab_detail_id"
  belongs_to :f100_lab_detail , class_name: "LabDetail", foreign_key: "f100_lab_detail_id"      
  belongs_to :rig_lab_detail  , class_name: "LabDetail", foreign_key: "rig_lab_detail_id"  
  belongs_to :rigep_lab_detail, class_name: "LabDetail", foreign_key: "rigep_lab_detail_id"    
  belongs_to :ten_lab_detail  , class_name: "LabDetail", foreign_key: "ten_lab_detail_id"
  belongs_to :agu_lab_detail  , class_name: "LabDetail", foreign_key: "agu_lab_detail_id"
  belongs_to :col_lab_detail  , class_name: "LabDetail", foreign_key: "col_lab_detail_id"
  belongs_to :con_lab_detail  , class_name: "LabDetail", foreign_key: "con_lab_detail_id"
  belongs_to :den_lab_detail  , class_name: "LabDetail", foreign_key: "den_lab_detail_id"
  belongs_to :r25_lab_detail  , class_name: "LabDetail", foreign_key: "r25_lab_detail_id"
  belongs_to :r100_lab_detail , class_name: "LabDetail", foreign_key: "r100_lab_detail_id"  
  belongs_to :cro_lab_detail  , class_name: "LabDetail", foreign_key: "cro_lab_detail_id"
  belongs_to :pcb_lab_detail  , class_name: "LabDetail", foreign_key: "pcb_lab_detail_id"
  belongs_to :fur_lab_detail  , class_name: "LabDetail", foreign_key: "fur_lab_detail_id"
  belongs_to :azu_lab_detail  , class_name: "LabDetail", foreign_key: "azu_lab_detail_id"
  belongs_to :azu48_lab_detail, class_name: "LabDetail", foreign_key: "azu48_lab_detail_id"
  belongs_to :azu72_lab_detail, class_name: "LabDetail", foreign_key: "azu72_lab_detail_id"
  belongs_to :pol_lab_detail  , class_name: "LabDetail", foreign_key: "pol_lab_detail_id"
  belongs_to :vis_lab_detail  , class_name: "LabDetail", foreign_key: "vis_lab_detail_id"
  belongs_to :par_lab_detail  , class_name: "LabDetail", foreign_key: "par_lab_detail_id"
  belongs_to :met_lab_detail  , class_name: "LabDetail", foreign_key: "met_lab_detail_id"
  belongs_to :inh_lab_detail  , class_name: "LabDetail", foreign_key: "inh_lab_detail_id"
  belongs_to :dbd_lab_detail  , class_name: "LabDetail", foreign_key: "dbd_lab_detail_id"
  belongs_to :sed_lab_detail  , class_name: "LabDetail", foreign_key: "sed_lab_detail_id"
  belongs_to :flu_lab_detail  , class_name: "LabDetail", foreign_key: "flu_lab_detail_id"
  belongs_to :inf_lab_detail  , class_name: "LabDetail", foreign_key: "inf_lab_detail_id"
  belongs_to :pas_lab_detail  , class_name: "LabDetail", foreign_key: "pas_lab_detail_id"

  belongs_to :fiq_norm  , class_name: "Norm", foreign_key: "fiq_norm_id"
  belongs_to :cro_norm  , class_name: "Norm", foreign_key: "cro_norm_id"
  belongs_to :pcb_norm  , class_name: "Norm", foreign_key: "pcb_norm_id"
  belongs_to :dbd_norm  , class_name: "Norm", foreign_key: "dbd_norm_id"
  belongs_to :inh_norm  , class_name: "Norm", foreign_key: "inh_norm_id"
  belongs_to :pol_norm  , class_name: "Norm", foreign_key: "pol_norm_id"

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_create :set_orientation_fiqui_values
  after_create :set_orientation_croma_values
  after_create :set_orientation_pcb_values
  
   
  # Validate
  #validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
  #after_create :create_report_values
  
  # Method Auto Diagnostic CROMAS
  def autodiagnostic_cromas
    #self.id
    #if 
    #mineral = 
  end


  # Method string on action show
  def str_fiq_date
    self.fiq_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_cro_date
    self.cro_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_pcb_date
    self.pcb_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_fur_date
    self.fur_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_par_date
    self.par_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_met_date
    self.met_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_pas_date
    self.pas_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_azu_date
    self.azu_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_pol_date
    self.pol_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_sed_date
    self.sed_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_vis_date
    self.vis_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_dbd_date
    self.dbd_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_flu_date
    self.flu_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_inf_date
    self.inf_date.strftime("%d-%m-%Y")
  end

  # Method string on action show
  def str_inh_date
    self.inh_date.strftime("%d-%m-%Y")
  end

  # Private Values
  private
    def save_default_values
      self.deleted = 0 
      # NORM FOR OIL_TYPE = MINERAL
      if self.rem_report.oil_type_id == 1 or  self.rem_report.oil_type_id == 2 or self.rem_report.oil_type_id == 3 or self.rem_report.oil_type_id == 8
        self.fiq_norm_id = 1  # IEEE C57.106-2015
        self.cro_norm_id = 2  # IEC 60599-2022
        self.pcb_norm_id = 3
        self.dbd_norm_id = 3
        self.inh_norm_id = 10
        self.pol_norm_id = 4
      # NORM FOR OIL_TYPE = SILICONA
      elsif self.rem_report.oil_type_id == 4
        self.fiq_norm_id = 5  # IEEE C57.111-1989(R2009),
        self.cro_norm_id = 6  # IEEE Std C57.146-2005
        self.pcb_norm_id = 3
        self.dbd_norm_id = 3
        self.inh_norm_id = 10
        self.pol_norm_id = 4     
      # NORM FOR OIL_TYPE = SINTETICO
      elsif self.rem_report.oil_type_id == 7
        self.fiq_norm_id = 12  # IEC 610203-2025
        self.cro_norm_id = 8  # IEEE Std C57.155-2014
        self.pcb_norm_id = 3
        self.dbd_norm_id = 3
        self.inh_norm_id = 10
        self.pol_norm_id = 4        
      # NORM FOR OIL_TYPE = VEGETAL 
      elsif self.rem_report.oil_type_id == 5
        self.fiq_norm_id = 12  # IEC 610203-2025
        self.cro_norm_id = 8  # IEEE Std C57.155-2014
        self.pcb_norm_id = 3
        self.dbd_norm_id = 3
        self.inh_norm_id = 10
        self.pol_norm_id = 4               
      end
      
    end 
    
    # Set Values for Fiquis
    def set_orientation_fiqui_values
      @transformer_type_id = self.rem_report.transformer_type_id
      puts  @transformer_type_id

      @transformer_oil_type_id = self.rem_report.oil_type_id
      puts @transformer_oil_type_id  

      @transformer_type_id = self.rem_report.transformer_type_id
      puts @transformer_type_id 

      @num_ten_info = self.rem_report.num_ten.split('/').map(&:to_f).max 
      @num_ten = @num_ten_info.to_i
      puts @num_ten 

      # SEARCH CONMUTADOR
      if @transformer_type_id.to_i == 10
        # CONDITIONS FOR CONMUTADOR <= 69 USADO
        if @num_ten <= 69
            update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
            # CONDITIONS FOR < 725. VEGETAL EN SERVICIO
            if @num_ten <= 72.5
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
            # CONDITIONS FOR < 170 VEGETAL EN SERVICIO  
            elsif @num_ten >= 170
              update_orientations = RemReportDetail.update(self.id,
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
            # CONDITIONS FOR OTHERS  CUIDADOOO COMENTAR DE NUEVO EN ERRROR
            update_orientations = RemReportDetail.update(self.id,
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
          update_orientations = RemReportDetail.update(self.id,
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
    
    # Set Values for Cromas
    def set_orientation_croma_values
      @transformer_type_id = self.rem_report.transformer_type_id
      puts  @transformer_type_id

      @transformer_oil_type_id = self.rem_report.oil_type_id
      puts @transformer_oil_type_id  

      @transformer_type_id = self.rem_report.transformer_type_id
      puts @transformer_type_id 

      @num_ten_info = self.rem_report.num_ten.split('/').map(&:to_f).max 
      @num_ten = @num_ten_info.to_i
      puts @num_ten 

      @num_pot_info = self.rem_report.num_pot.split('/').map(&:to_f).max 
      @num_pot = @num_pot_info.to_i
      puts @num_pot       

      # SEARCH CONMUTADOR
      if @transformer_type_id.to_i == 10
        # CONDITIONS FOR CONMUTADOR USADO
        update_orientations = RemReportDetail.update(self.id,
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
          update_orientations = RemReportDetail.update(self.id,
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
          update_orientations = RemReportDetail.update(self.id,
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
        if @transformer_type_id.to_i == 1 or 
           @transformer_type_id.to_i == 2 or
           @transformer_type_id.to_i == 3 or
           @transformer_type_id.to_i == 4 or
           @transformer_type_id.to_i == 5 or
           @transformer_type_id.to_i == 13

          # SEARCH MINERAL
          if @transformer_oil_type_id.to_i == 1
            # CONDITIONS FOR MINERAL DISTRIBUCION
            if @transformer_type_id.to_i == 2
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
              update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
            update_orientations = RemReportDetail.update(self.id,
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
            # CONDITIONS FOR OTHERS  CUIDADOOO COMENTAR DE NUEVO EN ERRROR
            update_orientations = RemReportDetail.update(self.id,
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
          update_orientations = RemReportDetail.update(self.id,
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
    
    # Set Values for PCB 
    def set_orientation_pcb_values
      # @transformer_type_id = self.rem_report.transformer_type_id
      # puts  @transformer_type_id
      # @transformer_oil_type_id = self.rem_report.oil_type_id
      # puts @transformer_oil_type_id  
      
      # rem_report_detail = RemReport
      #       # CONDITIONS FOR < 69 EN SERVICIO
      #       update_orientations = RemReportDetail.update(self.id,
      #       aci_ori:   "0.20 - máximo",
      #       f25_ori:   "0.50 - máximo",
      #       f90_ori:   "-",
      #       f100_ori:  "5.0 - máximo",
      #       rig_ori:   "40.0 - mínimo",
      #       rigep_ori: "-",
      #       ten_ori:   "25.0 - mínimo",
      #       agu_ori:   "35.0 - máximo",
      #       col_ori:   "-",
      #       con_ori:   "Brillante y Claro", #CONSULTAR CON JESSICA POR DEFECTO ES -
      #       den_ori:   "-"
      #       )      
    end
    

     

end