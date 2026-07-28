class TrappManagement::ImportFuranosController < ApplicationController
  before_action :authenticate_user

  # GET /view
  def step1
    if user_permission.include?(63)

      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      #@trapp_furanos = FuranoTrapp.select(:date_rehearsal).where("deleted=0")

      @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0    # No eliminados

      #NUEVO COMENTARIO PROBAR SI CREA LOS ADICIONALES
      #@query.type_report_eq = 0 #TIPO PRINCIPAL 

      @query.rem_report_details_fur_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
      @query.transformer_num_serie_in = @trapp_transformers.pluck(:num_serie) #QUE LOS TRAFOS EXISTAN EN TRAPP
      #@query.date_mue_not_in = @trapp_furanos.pluck(:date_rehearsal) #QUE SUBA LAS MUESTRAS DE FECHAS QUE NO EXISTEN

      @list_array =  @query.result

      redirect_on_back_to "/trapp_management/import_furanos/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end


  # GET/POST /view/
  def step2
    if user_permission.include?(63)
      if params[:search_customer].present?      
        @query = Transformer.find(1)
      else
        redirect_back(fallback_location: step1_trapp_management_import_furanos_url) 
      end
      redirect_on_back_to "/trapp_management/import_furanos/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end   
  end


  # GET/POST /view
  def step3
    if user_permission.include?(63)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_fur_val_or_rem_report_details_fur2_val_or_rem_report_details_fur3_val_or_rem_report_details_fur4_val_or_rem_report_details_fur5_val_or_rem_report_details_fur6_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  
      else      
        redirect_back(fallback_location: step1_trapp_management_import_furanos_url) 
      end
      redirect_on_back_to "/trapp_management/import_furanos/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /view
  def step4
    if user_permission.include?(63)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_fur_val_or_rem_report_details_fur2_val_or_rem_report_details_fur3_val_or_rem_report_details_fur4_val_or_rem_report_details_fur5_val_or_rem_report_details_fur6_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  

        @list_array.each do |array|
          transformer_trapp = TransformerTrapp.find_by(deleted: 0 , num_serie: array.transformer.num_serie)
          transformer_id = transformer_trapp.id

          furano_trapp = FuranoTrapp.new
          furano_trapp.transformer_id = transformer_id
          furano_trapp.date_rehearsal = array.date_mue  
          furano_trapp.num_fal = array.rem_report_details.first.fur_val.to_f
          furano_trapp.num_hme = array.rem_report_details.first.fur2_val.to_f
          furano_trapp.num_ace = array.rem_report_details.first.fur3_val.to_f
          furano_trapp.num_mfu = array.rem_report_details.first.fur4_val.to_f
          furano_trapp.num_fua = array.rem_report_details.first.fur5_val.to_f
          #furano_trapp.num_pol = array.rem_report_details.first.fur6_val.to_f
          furano_trapp.deleted = 0
          furano_trapp.save
        end
        redirect_to "/trapp_management/import_furanos/steps_done"
        redirect_on_back_to "/trapp_management/import_furanos/step1"
      else
        redirect_back(fallback_location: step1_trapp_management_import_furanos_url) 
      end
      redirect_on_back_to "/trapp_management/import_furanos/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end


  # GET/POST /view
  def steps_done
    if user_permission.include?(63)
      redirect_on_back_to "/trapp_management/import_furanos/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

end