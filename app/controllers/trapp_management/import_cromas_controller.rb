class TrappManagement::ImportCromasController < ApplicationController
  before_action :authenticate_user

  # GET /view
  def step1
    if user_permission.include?(61)

      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      #@trapp_chromatographicals = ChromatographicalTrapp.select(:date_rehearsal).where("deleted=0")

      @query = RemReport.includes([:transformer]).ransack(params[:q])   
      @query.deleted_eq =  0    # No eliminados
      
      #NUEVO COMENTARIO PROBAR SI CREA LOS ADICIONALES
      #@query.type_report_eq = 0 #TIPO PRINCIPAL 

      @query.rem_report_details_cro_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
      @query.transformer_num_serie_in = @trapp_transformers.pluck(:num_serie) #QUE LOS TRAFOS EXISTAN EN TRAPP
      #@query.date_mue_not_in = @trapp_chromatographicals.pluck(:date_rehearsal) #QUE SUBA LAS MUESTRAS DE FECHAS QUE NO EXISTEN

      @list_array =  @query.result

      redirect_on_back_to "/trapp_management/import_cromas/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end


  # GET/POST /view/
  def step2
    if user_permission.include?(61)
      if params[:search_customer].present?      
        @query = Transformer.find(1)
      else
        redirect_back(fallback_location: step1_trapp_management_import_cromas_url) 
      end
      redirect_on_back_to "/trapp_management/import_cromas/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end   
  end


  # GET/POST /view
  def step3
    if user_permission.include?(61)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_cro_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  
      else      
        redirect_back(fallback_location: step1_trapp_management_import_cromas_url) 
      end
      redirect_on_back_to "/trapp_management/import_cromas/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /view
  def step4
    if user_permission.include?(61)
      if params[:transformer_series].present?
        @search_tramsformers = params[:transformer_series] 

        @query = RemReport.includes(:rem_report_details,transformer: [:customer,:transformer_type], rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
        @query.deleted_eq =  0    # No eliminados
        @query.type_report_eq = 0 #TIPO PRINCIPAL
        @query.rem_report_details_cro_val_gteq = 0 #QUE HIDROGENO SEA MAYOR A CERO
        @query.transformer_num_serie_in = @search_tramsformers   #QUE LOS TRAFOS EXISTAN EN TRAPP
 
        @list_array =  @query.result  

        # @list_array.each do |array|
        #   #transformer_trapp = TransformerTrapp.find_by(deleted: 0 , num_serie: array.transformer.num_serie, num_tag: array.transformer.num_tag)
        #   #transformer_trapp = TransformerTrapp.find_by(
        #   #                      deleted: 0,
        #   #                      num_serie: array.transformer.num_serie,
        #   #                      num_tag: array.transformer.num_tag
        #   #                    ) || TransformerTrapp.find_by(
        #   #                      deleted: 0,
        #   #                      num_serie: array.transformer.num_serie
        #   #                    ).order(:id).last
        #   transformer_trapp = TransformerTrapp.find_by(
        #                        deleted: 0,
        #                        num_serie: array.transformer.num_serie
        #                      ).order(:id).last


        #   transformer_id = transformer_trapp.id

        #   chromatographical_trapp = ChromatographicalTrapp.new
        #   chromatographical_trapp.transformer_id = transformer_id
        #   chromatographical_trapp.date_rehearsal = array.date_mue  
        #   chromatographical_trapp.num_hid = array.rem_report_details.first.cro_val
        #   chromatographical_trapp.num_oxi = array.rem_report_details.first.cro2_val
        #   chromatographical_trapp.num_nit = array.rem_report_details.first.cro3_val
        #   chromatographical_trapp.num_met = array.rem_report_details.first.cro4_val
        #   chromatographical_trapp.num_mon = array.rem_report_details.first.cro5_val
        #   chromatographical_trapp.num_dio = array.rem_report_details.first.cro6_val
        #   chromatographical_trapp.num_eti = array.rem_report_details.first.cro7_val
        #   chromatographical_trapp.num_eta = array.rem_report_details.first.cro8_val
        #   chromatographical_trapp.num_ace = array.rem_report_details.first.cro9_val
        #   chromatographical_trapp.deleted = 0
        #   chromatographical_trapp.save
        # end


        @list_array.each do |array|
          transformer_trapp = TransformerTrapp.find_by(deleted: 0 , num_serie: array.transformer.num_serie)
          transformer_id = transformer_trapp.id

          chromatographical_trapp = ChromatographicalTrapp.new
          chromatographical_trapp.transformer_id = transformer_id
          chromatographical_trapp.date_rehearsal = array.date_mue  
          chromatographical_trapp.num_hid = array.rem_report_details.first.cro_val
          chromatographical_trapp.num_oxi = array.rem_report_details.first.cro2_val
          chromatographical_trapp.num_nit = array.rem_report_details.first.cro3_val
          chromatographical_trapp.num_met = array.rem_report_details.first.cro4_val
          chromatographical_trapp.num_mon = array.rem_report_details.first.cro5_val
          chromatographical_trapp.num_dio = array.rem_report_details.first.cro6_val
          chromatographical_trapp.num_eti = array.rem_report_details.first.cro7_val
          chromatographical_trapp.num_eta = array.rem_report_details.first.cro8_val
          chromatographical_trapp.num_ace = array.rem_report_details.first.cro9_val
          chromatographical_trapp.deleted = 0
          chromatographical_trapp.save
        end
        
        redirect_to "/trapp_management/import_cromas/steps_done"
        redirect_on_back_to "/trapp_management/import_cromas/step1"
      else
        redirect_back(fallback_location: step1_trapp_management_import_cromas_url) 
      end
      redirect_on_back_to "/trapp_management/import_cromas/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end


  # GET/POST /view
  def steps_done
    if user_permission.include?(61)
      redirect_on_back_to "/trapp_management/import_cromas/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

end