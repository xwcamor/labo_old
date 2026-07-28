class Rem < ApplicationRecord

  # Model relationships
  belongs_to :rem_user_signature
  belongs_to :customer
  belongs_to :sampler

  #belongs_to :user

  #belongs_to :delete_user  , class_name: "User", foreign_key: "delete_user_id"

  has_many :rem_correlatives, dependent: :destroy
  has_many :rem_jobs, through: :rem_correlatives
  accepts_nested_attributes_for :rem_correlatives, allow_destroy: true

  
  # Audit Gem
  audited
  has_associated_audits

  # Actions using private
  before_save :save_default_values, :if => :new_record?
  after_update :create_rem_correlatives
  #after_update :remove_rem_correlatives

  # Validations
  #validates_uniqueness_of :num_doc, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
  validate :non_zero
  #validates_uniqueness_of :date_received, :scope => [:customer_id], conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro ya existe."
 
  def non_zero
    #self.qty_num_pack = nº envases
    #self.qty_num_test = nº pruebas
    if self.qty_num_test > self.qty_num_pack  
       self.errors.add(:deleted, "Field can't be zero")
    end
  end

  # RANSACK QUERY  
  ransacker :date_received2 , type: :date do
    Arel.sql('date(date_received)')
  end

  # Method string on action show
  def str_num_os
    if self.num_os.blank? or self.num_os.nil? or self.num_os.empty?
      return "Pendiente" 
    else
      return self.num_os   
    end
  end

  # Method string on action show
  def str_state
    return "Desbloqueado" if state == 0
    return "Bloqueado"    if state == 1
  end

  # Method string on action show
  def str_state_report
    return "Incompleto"    if state == 0
    return "Completado"    if state == 1
  end  

  # Method string on action show
  def str_state_report_alert
    return "<span class='badge bg-danger' title='Pendiente'>Pendiente</span>".html_safe    if state == 0
    return "<span class='badge bg-success' title='Completado'>Completado</span>".html_safe  if state == 1
  end  

  # Method string on action show
  def str_validity
    return "Pendiente de Confirmar" if validity == 0
    return "Confirmado y Revisado"  if validity == 1
  end

  # Method string on action show
  def str_is_urgent
    return "Normal"  if is_urgent == 0
    return "Alta"    if is_urgent == 1
  end

  # Method display full_name
  def str_date_received
    self.date_received.strftime("%d-%m-%Y  %H-%M") rescue "-"
  end 

  # Method string on action show
  def str_date_received_table
    self.date_received.strftime("%Y-%m-%d")
  end

  # Method display full_name
  def str_date_deliver
    self.date_deliver.strftime("%d-%m-%Y") rescue "-"
  end 

  # Método para calcular días restantes
  def days_remaining
    return nil if date_deliver.nil?

    #(date_deliver - date_received.to_date).to_i
    (date_deliver - Date.today).to_i
  end

  # Check urgency level
  def urgency_class
    return 'bg-danger text-white'  if days_remaining.present? && days_remaining <= 2
    return 'bg-warning' if days_remaining.present? && days_remaining.between?(3, 4)
    return 'bg-success' if days_remaining.present? && days_remaining > 4
  
  end


  ransacker :days_remaining do
    Arel.sql("CASE WHEN date_deliver IS NOT NULL THEN DATEDIFF(date_deliver, date_received) ELSE NULL END")
  end


  # Method string on action show
  def str_type_report_icon
    @rem_correlatives = RemCorrelative.where("deleted = 0 AND rem_id = ?",self.id)
    @rem_reports = RemReport.where("deleted = 0 AND type_report = 0 AND rem_correlative_id IN (?)",@rem_correlatives.map { |e| e.id })
    @qty_num_test = self.qty_num_test

    if @rem_reports.size < @qty_num_test.to_i
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe
    else
      return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe      
    end
  end


  # Method string on action show
  def str_ea_val_icon
    return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe if ea_val == 0
    return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe if ea_val == 1
  end

  # Method string on action show
  def str_va_val_icon
    return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe if va_val == 0
    return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe if va_val == 1
  end

  # Method string on action show
  def str_tc_val_icon
    return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe if dc_val == 0
    return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe if dc_val == 1
  end  

  # Method string on action show
  def str_correlative_icon
    return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe if correlative_confirmed == 0
    return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe if correlative_confirmed == 1    
  end  

  # Method string on action show
  def str_tr_icon
    @rem_correlatives = RemCorrelative.where("deleted=0 AND pending_tr = 1 AND rem_id = ?",self.id)
    if @rem_correlatives.size > 0
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe
    else
      return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe      
    end
  end

  # Method string on action show
  def str_tk_icon
    @rem_correlatives = RemCorrelative.where("deleted=0 AND pending_tk = 1 AND rem_id = ?",self.id)
    if @rem_correlatives.size > 0
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe      
    else
      return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe
    end
  end

  # Method string on action show
  def str_va_icon
    @rem_correlatives = RemCorrelative.where("deleted=0 AND pending_va = 1 AND rem_id = ?",self.id)
    if @rem_correlatives.size > 0
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;''></i>".html_safe
    else
      return "<i class='fa-thin fa-circle-check' style='color: #5e8763;''></i>".html_safe    
    end
  end  

  # Method string on action show
  def str_type_report_icon_text
    #@rem_correlatives = RemCorrelative.where("deleted = 0 AND rem_id = ?",self.id)
    #@rem_reports = RemReport.where("deleted = 0 AND type_report = 0 AND rem_correlative_id IN (?)",@rem_correlatives.map { |e| e.id })
    @rem_reports = RemReport.where("deleted = 0 AND type_report = 0  AND rem_correlative_id IN ( select id from rem_correlatives where deleted=0 AND rem_id = #{self.id} )")
    @qty_num_test = self.qty_num_test

    if @rem_reports.size < @qty_num_test.to_i
      return "No"
    else
      return "Si"     
    end
  end

  # Method string on action show
  def str_ea_val_icon_text
    return "No" if ea_val == 0
    return "Si" if ea_val == 1
  end

  # Method string on action show
  def str_va_val_icon_text
    return "No" if va_val == 0
    return "Si" if va_val == 1
  end

  # Method string on action show
  def str_tc_val_icon_text
    return "No" if dc_val == 0
    return "Si" if dc_val == 1
  end  

  # Method string on action show
  def str_correlative_icon_text
    return "No" if correlative_confirmed == 0
    return "Si" if correlative_confirmed == 1    
  end  

  # Method string on action show
  def str_tr_icon_text
    @tr_rem_correlatives = RemCorrelative.where("deleted=0 AND pending_tr = 1 AND rem_id = ?",self.id).size
    if @tr_rem_correlatives  > 0
      return "No"
    else
      return "Si"
    end
  end

  # Method string on action show
  def str_tk_icon_text
    @tk_rem_correlatives = RemCorrelative.where("deleted=0 AND pending_tk = 1 AND rem_id = ?",self.id).size
    if @tk_rem_correlatives > 0
      return "No"
    else
      return "Si"
    end
  end

  # Method string on action show
  def str_va_icon_text
    @va_rem_correlatives = RemCorrelative.where("deleted=0 AND pending_va = 1 AND rem_id = ?",self.id).size
    if @va_rem_correlatives > 0
      return "No"
    else
      return "Si"
    end
  end


  # Method string on action show
  def str_ea_val
    return "<i class='fa-solid fa-check' style='color: #0e6303;''></i> Envase(s) Adecuado(s)".html_safe                    if ea_val == 1
    return "<i class='fa-solid fa-regular fa-xmark' style='color: #af0e0e;''></i> Envase(s) Quebrado ó Roto(s)".html_safe  if ea_val == 0
  end

  # Method string on action show
  def str_va_val
    return "<i class='fa-solid fa-check' style='color: #0e6303;''></i> Volumen Adecuado(s)".html_safe                 if va_val == 1
    return "<i class='fa-solid fa-regular fa-xmark' style='color: #af0e0e;''></i> Volumen Insuficiente(s)".html_safe  if va_val == 0
  end

  # Method string on action show
  def str_tc_val
    return "<i class='fa-solid fa-check' style='color: #0e6303;''></i> Tarjeta(s) Completa(s)".html_safe              if dc_val == 1
    return "<i class='fa-solid fa-regular fa-xmark' style='color: #af0e0e;''></i> Faltan Datos".html_safe             if dc_val == 0
  end  

  # Method string str_series_done
  def str_series_done
    if self.correlative_confirmed.to_i == 1 
      if self.series_done == 1
        return "<i class='fa-thin fa-circle-check' style='color: #5e8763;'></i>".html_safe
      else
        return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
      end
    else
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
    end
  end

  # Method string str_jobs_done
  def str_jobs_done
    if self.correlative_confirmed.to_i == 1 
      if self.jobs_done == 1
        return "<i class='fa-thin fa-circle-check' style='color: #5e8763;'></i>".html_safe
      else
        return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
      end
    else
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
    end
  end

  # Method string str_datas_done
  def str_datas_done
    if self.correlative_confirmed.to_i == 1 
      if self.datas_done == 1
        return "<i class='fa-thin fa-circle-check' style='color: #5e8763;'></i>".html_safe
      else
        return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
      end
    else
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
    end
  end

  # Method string str_reports_done
  def str_reports_done
    if self.correlative_confirmed.to_i == 1 
      if self.reports_done == 1
        return "<i class='fa-thin fa-circle-check' style='color: #5e8763;'></i>".html_safe
      else
        return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
      end
    else
      return "<i class='fa-thin fa-circle-exclamation fa-beat' style='color: #df722a;'></i>".html_safe
    end
  end    

  def remove_rem_correlatives
    @deleted = self.deleted  
    
    if @deleted == 1
      @rem_correlatives = RemCorrelative.where("rem_id= ?",self.id)
      @rem_jobs = RemJob.where("rem_id= ?",self.id)

      @query_remove_rem_jobs = RemJob.where("rem_correlative_id IN (?)", @rem_correlatives.map { |e| e.id }).update_all(deleted: 1)
      @query_remove_rem_correlatives = RemCorrelative.where("rem_id = ?", self.id ).update_all(deleted: 1)
      @query_remove_rem_reports = RemReport.where("rem_correlative_id IN (?)", @rem_correlatives.map { |e| e.id }).update_all(deleted: 1)
    end

  end


  # Pagination = 10
  self.per_page = 10

  # Private Methods
  private
    # Asignaciòn de valores por defecto
    def save_default_values
      self.deleted = 0    
      self.state = 0  
      self.validity = 0  
      self.correlative_confirmed = 0
    end 
    
    # Creaciòn de correlativos
    def create_rem_correlatives
      # Se extraen los atributos necesarios del objeto actual.
      @correlative_confirmed = self.correlative_confirmed  
      @num_correlatives      = self.qty_num_test
      @deleted               = self.deleted

      # Se procede únicamente si los correlativos están confirmados y el registro no está eliminado.
      if @correlative_confirmed == 1 && @deleted == 0
        # Se cuentan los correlativos ya asociados a este objeto (no eliminados).
        @count_rem_correlatives = RemCorrelative.where("deleted = 0 AND rem_id = ?", self.id).size

        # Si no existen correlativos para este objeto, se procede a crearlos.
        if @count_rem_correlatives.to_i == 0
          @num_correlatives.times do |i|
            # Se busca el último correlativo para el año actual (no eliminado).
            @last_correlative = RemCorrelative.where("deleted = 0 AND year_test = ?", Date.today.year)
                                              .order(:num_test)
                                              .last

            # Si no hay correlativo para el año actual se inicia en 1;
            # de lo contrario, se le suma 1 al último número encontrado.
            @max_value = @last_correlative.nil? ? 1 : @last_correlative.num_test.to_i + 1

            # Se crea el nuevo correlativo, asociándolo al objeto actual,
            # asignando el año actual y el número correlativo calculado.
            RemCorrelative.create(rem_id: self.id, year_test: Date.today.year, num_test: @max_value)
          end
        end
      end
    end



end 