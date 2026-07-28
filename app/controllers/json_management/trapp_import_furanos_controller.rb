class JsonManagement::TrappImportFuranosController < ApplicationController
  before_action :authenticate_user
  layout :false
   
  # GET/POST /json_management/trapp_import_transformers
  def index
    if user_permission.include?(63)
      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      #@trapp_chromatographicals = ChromatographicalTrapp.select(:date_rehearsal).where("deleted=0")

      @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0    # No eliminados
      @query.type_report_eq = 0 #TIPO PRINCIPAL
      @query.rem_report_details_fur_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
      @query.transformer_num_serie_in = @trapp_transformers.pluck(:num_serie) #QUE LOS TRAFOS EXISTAN EN TRAPP
      #@query.date_mue_not_in = @trapp_chromatographicals.pluck(:date_rehearsal) #QUE SUBA LAS MUESTRAS DE FECHAS QUE NO EXISTEN

      @list_array =  @query.result  
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /json_management/trapp_import_transformers/customer_id
  def show
    if user_permission.include?(63)
      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      #@trapp_chromatographicals = ChromatographicalTrapp.select(:date_rehearsal).where("deleted=0")

      @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0    # No eliminados
      @query.type_report_eq = 0 #TIPO PRINCIPAL
      @query.rem_report_details_fur_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
      @query.transformer_num_serie_in = @trapp_transformers.pluck(:num_serie) #QUE LOS TRAFOS EXISTAN EN TRAPP
      #@query.date_mue_not_in = @trapp_chromatographicals.pluck(:date_rehearsal) #QUE SUBA LAS MUESTRAS DE FECHAS QUE NO EXISTEN
      @query.transformer_customer_id_eq =  params[:id] # POR ID DE CLIENTE

      @list_array =  @query.result  
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  
end