class TrappManagement::ImportFiquisController < ApplicationController
  before_action :authenticate_user

  # GET /view
  def step1
    if user_permission.include?(62)

      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      #@trapp_physicals = PhysicalTrapp.select(:date_rehearsal).where("deleted=0")

      @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0    # No eliminados

      #NUEVO COMENTARIO PROBAR SI CREA LOS ADICIONALES
      #@query.type_report_eq = 0 #TIPO PRINCIPAL 

      @query.rem_report_details_aci_val_or_rem_report_details_f25_val_or_rem_report_details_f100_val_or_rem_report_details_rig_val_or_rem_report_details_rigep_val_or_rem_report_details_ten_val_or_rem_report_details_agu_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
      @query.transformer_num_serie_in = @trapp_transformers.pluck(:num_serie) #QUE LOS TRAFOS EXISTAN EN TRAPP
      #@query.date_mue_not_in = @trapp_physicals.pluck(:date_rehearsal) #QUE SUBA LAS MUESTRAS DE FECHAS QUE NO EXISTEN

      @list_array =  @query.result

      redirect_on_back_to "/trapp_management/import_fiquis/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end


  # GET/POST /view/
  def step2
    if user_permission.include?(62)
      if params[:search_customer].present?      
        @query = Transformer.find(1)
      else
        redirect_back(fallback_location: step1_trapp_management_import_fiquis_url) 
      end
      redirect_on_back_to "/trapp_management/import_fiquis/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end   
  end


  # GET/POST /view
  def step3
    if user_permission.include?(62)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_aci_val_or_rem_report_details_f25_val_or_rem_report_details_f100_val_or_rem_report_details_rig_val_or_rem_report_details_rigep_val_or_rem_report_details_ten_val_or_rem_report_details_agu_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  
      else      
        redirect_back(fallback_location: step1_trapp_management_import_fiquis_url) 
      end
      redirect_on_back_to "/trapp_management/import_fiquis/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /view
  def step4
    if user_permission.include?(62)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_aci_val_or_rem_report_details_f25_val_or_rem_report_details_f100_val_or_rem_report_details_rig_val_or_rem_report_details_rigep_val_or_rem_report_details_ten_val_or_rem_report_details_agu_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  

        @list_array.each do |array|
          transformer_trapp = TransformerTrapp.find_by(deleted: 0 , num_serie: array.transformer.num_serie)
          transformer_id = transformer_trapp.id

          physical_trapp = PhysicalTrapp.new
          physical_trapp.transformer_id = transformer_id
          physical_trapp.date_rehearsal = array.date_mue  
          physical_trapp.num_acid = array.rem_report_details.first.aci_val.to_f
          physical_trapp.num_pot = array.rem_report_details.first.f25_val.to_f
          physical_trapp.num_pot2 = array.rem_report_details.first.f100_val.to_f
          physical_trapp.num_rig = array.rem_report_details.first.rig_val.to_f
          physical_trapp.num_rig2 = array.rem_report_details.first.rigep_val.to_f
          physical_trapp.num_ten = array.rem_report_details.first.ten_val.to_f
          physical_trapp.num_wat = array.rem_report_details.first.agu_val.to_f
          physical_trapp.deleted = 0
          physical_trapp.save
        end
        redirect_to "/trapp_management/import_fiquis/steps_done"
        redirect_on_back_to "/trapp_management/import_fiquis/step1"
      else
        redirect_back(fallback_location: step1_trapp_management_import_fiquis_url) 
      end
      redirect_on_back_to "/trapp_management/import_fiquis/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end


  # GET/POST /view
  def steps_done
    if user_permission.include?(62)
      redirect_on_back_to "/trapp_management/import_fiquis/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

end