class ImManagement::RemsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_model_validate, only: [:validate]
  before_action :set_model_approve, only: [:approve]
  before_action :set_select, only: [:new, :edit,:create, :update]
  #layout "popup_actions", only: [:new,:edit,:delete]

  # GET/POST /url/search
  def search
    index
    render :index
  end

  # GET /url
  def index
    if user_permission.include?(40)
      # selectboxes
      @samplers = Sampler.select("id,name").where("deleted=0 AND id IN (select DISTINCT(sampler_id) from rems where deleted=0)")
      @os_nums = Rem.select(:num_os).distinct.where("deleted=0").order("num_os ASC")
      #@customers = Customer.find_by_sql(["SELECT id,name FROM tr_app_development.customers WHERE (tr_app_development.customers.deleted=0 AND tr_app_development.customers.id IN (select DISTINCT(lab_app_development.rems.customer_id) from lab_app_development.rems where lab_app_development.rems.deleted=0)) ORDER BY name ASC"])
      @rem_customers = Rem.select(:customer_id).distinct.where("deleted=0")      
      @customers = Customer.select(:id,:name).where("deleted=0 AND id IN (?)",@rem_customers.pluck(:customer_id)).order("name ASC")
      @rem_user_signatures = RemUserSignature.select("id,name").where("deleted=0 AND id IN (select DISTINCT(rem_user_signature_id) from rems where deleted=0)").order("name ASC")

      # Parameters search
      @search_sampler =          params[:search_sampler]
      @search_num_os =           params[:search_num_os]
      @search_date_ini =         params[:search_date_ini]
      @search_date_end =         params[:search_date_end]  
      @search_customer =         params[:search_customer]
      @search_signature =        params[:search_signature]
      @search_qty_num_test_start=params[:search_qty_num_test_start]
      @search_qty_num_test_end = params[:search_qty_num_test_end]
      @search_series_done =      params[:search_series_done]
      @search_jobs_done =        params[:search_jobs_done]
      @search_datas_done =       params[:search_datas_done]
      @search_reports_done =     params[:search_reports_done]
      @search_state =            params[:search_state]
      @search_is_urgent =        params[:search_is_urgent]
      @search_correlativo =      params[:search_correlativo]
      @search_correlativo_year = params[:search_correlativo_year]
      @search_deliver_ini =      params[:search_deliver_ini]
      @search_deliver_end =      params[:search_deliver_end]  
      @search_trafo =            params[:search_trafo]  

      # Parameters search dashboard
      @search_os = params[:num_os]
      @search_correlative = params[:num_correlative]
      @search_serie = params[:num_serie]
      @search_task = params[:num_task]
      @search_test = params[:num_test]
      @search_priority = params[:num_priority]
      @search_report_pending = params[:num_report_pending]
      @search_report_state = params[:num_report_state]
      
      # Begin RANSACK
      @query = Rem.includes(:sampler, :customer, :rem_user_signature ).ransack(params[:q])   
      @query.deleted_eq =  0
      @query.sampler_id_eq = @search_sampler  if @search_sampler.to_i > 0
      @query.date_received_gteq = @search_date_ini  if @search_date_ini.present?
      @query.date_received_lteq = @search_date_end  if @search_date_end.present?      
      @query.num_os_cont = @search_num_os  if @search_num_os.present? && @search_num_os.to_i != 0    
      @query.num_os_eq = " "  if @search_num_os.present? && @search_num_os.to_s == "Pendiente"
      @query.customer_id_eq = @search_customer  if @search_customer.to_i > 0
      @query.rem_user_signature_id_eq = @search_signature  if @search_signature.to_i > 0
      @query.qty_num_test_gteq = @search_qty_num_test_start  if @search_qty_num_test_start.present?
      @query.qty_num_test_lteq = @search_qty_num_test_end  if @search_qty_num_test_end.present?  
      @query.series_done_eq = @search_series_done  if @search_series_done.to_i < 2
      @query.jobs_done_eq = @search_jobs_done  if @search_jobs_done.to_i < 2
      @query.datas_done_eq = @search_datas_done  if @search_datas_done.to_i < 2
      @query.reports_done_eq = @search_reports_done  if @search_reports_done.to_i < 2
      @query.state_eq = @search_state  if @search_state.to_i < 2
      @query.is_urgent_eq = @search_is_urgent  if @search_is_urgent.to_i < 2
      @query.date_deliver_gteq = @search_deliver_ini  if @search_deliver_ini.present?
      @query.date_deliver_lteq = @search_deliver_end  if @search_deliver_end.present?   


      @query.rem_correlatives_deleted_eq =  0                           if @search_correlativo.present?
      @query.rem_correlatives_year_test_eq = @search_correlativo_year   if @search_correlativo.present?
      @query.rem_correlatives_num_test_eq = @search_correlativo         if @search_correlativo.present?
      @query.rem_correlatives_transformer_num_serie_eq = @search_trafo  if @search_trafo.present? 

      @query.num_os_blank =  true                 if @search_os.to_i == 1   

      @query.correlative_confirmed_eq =  0        if @search_correlative.to_i == 1 

      @query.rem_correlatives_pending_tr_eq = 1   if @search_serie.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_serie.to_i == 1  

      @query.rem_correlatives_pending_tk_eq = 1   if @search_task.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_task.to_i == 1  

      @query.rem_correlatives_pending_va_eq = 1   if @search_test.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_test.to_i == 1   
      
      @query.is_urgent_eq =  1   if @search_priority.to_i == 1 
      #@query.rem_correlatives_is_urgent_eq =  1   if @search_priority.to_i == 1 
      #@query.rem_correlatives_pending_va_eq = 1   if @search_priority.to_i == 1 
      #@query.rem_correlatives_deleted_eq = 0      if @search_priority.to_i == 1 
      
      if @search_report_pending.to_i == 1 
        @rem_reports_all = RemReport.select(:rem_correlative_id).where("deleted=0")
        @query.rem_correlatives_id_not_in = @rem_reports_all.pluck(:rem_correlative_id)
        @query.rem_correlatives_deleted_eq =  0
      end
      

      if @search_report_state.to_i == 1   
        @rem_reports_all = RemReport.select(:rem_correlative_id).where("deleted=0")
        @query.rem_correlatives_rem_reports_deleted_eq = 0                                 
        @query.rem_correlatives_rem_reports_state_eq = 1                                   
        @query.rem_correlatives_id_in = @rem_reports_all.pluck(:rem_correlative_id) 
      end

      # Order and Pagination
      @list_array = @query.result(distinct: true).order("date_received DESC").paginate(page: params[:page] )

      # Export all records
      @export_results = @query.result.order("date_received DESC")
      @export_results_count =  @export_results.size

      respond_to do |format|
        format.html

        format.xlsx { render xlsx: 'export', filename: "Reporte_de_registro_de_muestras_#{Time.now.strftime('%d_%m_%Y')}.xlsx" }

        format.xls { 
          send_data render_to_string(
            :partial=>"im_management/rems/partials/xls_records"),
            :filename => "Reporte_de_registro_de_muestras_#{Time.now.strftime("%d_%m_%Y")}.xls"
          }
        #format.xlsx {render xlsx: 'download',filename: "reporte.xlsx"}
      end   

    
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/1
  def show
    if user_permission.include?(42)
      #@lab_category_details = LabCategoryDetail.includes(:lab_category_detail_type).where("id = 1") 
      #@rim_details = RimDetail.includes(:lab_category_detail_type,:lab_detail,:transformer, :lab_category_detail=>[:lab_category_detail_type]).where("deleted= 0 AND rim_id = ?", @main_model.id)
      #@rim_reports = RimReport.where("deleted= 0 AND rim_id = ?", @main_model.id)
      @list_correlatives = RemCorrelative.includes(:transformer ).where("deleted=0 AND rem_id = ?",@main_model.id)
      #@list_rem_reports = RemReport.includes(:rem_report_reason, rem_correlative: [:transformer, rem: [:customer] ] ).where("deleted=0 AND rem_correlative_id IN (?)",@list_correlatives.map { |e| e.id })
      #@list_rem_reports = RemReport.includes(:rem_report_reason, rem_correlative: [:transformer, rem: [:customer] ] ).where("deleted=0 AND rem_correlative_id IN (select id from rem_correlatives where deleted=0 AND rem_id = #{@main_model.id} )")
      @count_correlatives = RemCorrelative.where("deleted=0 AND rem_id = ?",@main_model.id).size
      @count_reports = RemReport.where("deleted=0 AND rem_correlative_id IN (select id from rem_correlatives where rem_id = #{@main_model.id} )").size
      @jobs_unassigned = RemJob.where("deleted=0  AND rem_correlative_id IN (?)",@list_correlatives.map { |e| e.id }) 
      @all_states_zero = @jobs_unassigned.where.not(state: 0).empty?
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/new
  def new
    if user_permission.include?(41)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if user_permission.include?(43)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /url
  def create
    @main_model = Rem.new(model_params)
    if @main_model.save
      flash[:notice] = 'Ingreso de Muestras creado correctamente.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
      redirect_to im_management_rem_path(@main_model)
    else
      flash[:notice] = 'El Nº de Muestras para analizar no debe ser mayor al Total de Envases ingresados.'
      flash[:type_message] = 'danger'
      render :new
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Se actualizó el registro correctamente.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
      redirect_to im_management_rem_path(@main_model)
    else
      flash[:notice] = 'El Nº de Muestras para analizar no debe ser mayor al Total de Envases ingresados.'
      flash[:type_message] = 'danger'
      render :edit
    end
  end

  # GET /url/1  custom action for update (route is on post)
  def update_data
     @main_model = Rem.find(params[:rem_id])
    if @main_model.update(model_params)
      flash[:notice] = 'Se cambió el estado del registro.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
      redirect_to im_management_rems_path
    end    
  end

  # GET /url/1  custom action for update (route is on post)
  def update_state
     @main_model = Rem.find(params[:rem_id])
    if @main_model.update(model_params)
      flash[:notice] = 'Se cambió el estado del registro.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
      redirect_to im_management_rems_path
    end    
  end
  
  # GET /url/1/delete
  def delete
    if user_permission.include?(44)
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/approve
  def approve
    if user_permission.include?(41)
      redirect_to "/im_management/rems" if @main_model.validity.to_i == 1
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/validate
  def validate
    if user_permission.include?(46)
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/admin
  def admin
    if user_permission.include?(48)
      @main_model = Rem.find(params[:rem_id])
      @list_correlatives = RemCorrelative.where("deleted=0 AND rem_id = ?",@main_model.id)
      @list_rem_reports = RemReport.where("deleted=0 AND rem_correlative_id IN (?)",@list_correlatives.map { |e| e.id })
      redirect_on_back_to "/im_management/rems" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1
  def show_reports
    if user_permission.include?(47)
      @main_model = Rem.find(params[:rem_id])
      @list_rem_reports = RemReport.includes(:rem_report_reason, rem_correlative: [transformer: [:oil_type,:transformer_type], rem: [:customer] ] ).where("deleted=0 AND rem_correlative_id IN (select id from rem_correlatives where deleted=0 AND rem_id = #{@main_model.id} )")
      @count_correlatives = RemCorrelative.where("deleted=0 AND rem_id = ?",@main_model.id).size
      @count_reports = RemReport.where("deleted=0 AND rem_correlative_id IN (select id from rem_correlatives where rem_id = #{@main_model.id} )").size      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end



  # GET /url/1.format
  def partial_report
    if user_permission.include?(42)

      @main_model = Rem.find(params[:rem_id])
      @list_correlatives = RemCorrelative.where("deleted=0  AND rem_id = ?",@main_model.id)
      @list_rem_reports = RemReport.where("deleted=0 AND type_report= 0 AND rem_correlative_id IN (?)",@list_correlatives.map { |e| e.id })
      #render :layout => false     
      respond_to do |format|
        format.html
        format.xls { 
          send_data render_to_string(
            :partial=>"im_management/rems/partials/xls_partial_report"),
            :filename => "Reporte_ingreso_muestras_#{@main_model.date_received.strftime("%d_%m_%Y")}.xls"
          }      
      end 


    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # DELETE /url/1
  def destroy
    @main_model.update_columns(:deleted => 1, :delete_description => params[:description],:delete_user_id => current_user.id )
    @main_model.remove_rem_correlatives
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to im_management_rems_path
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = Rem.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data

    end

    # Callback New Model.
    def set_model_new
      @main_model = Rem.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = Rem.find(params[:rem_id])
    end

    # Callback Get Param Id for Delete Method.
    def set_model_validate   
      @main_model = Rem.find(params[:rem_id])
    end

    # Callback Get Param Id for Delete Method.
    def set_model_approve
      @main_model = Rem.find(params[:rem_id])
    end

    # Callback for Select Options.
    def set_select
      @customers = Customer.where(deleted: 0).order("name ASC")
      @samplers = Sampler.where(deleted: 0)
      @rim_user_signatures = RemUserSignature.where(deleted: 0)
    end  

    def sort_order
      if params[:q] && params[:q][:s].present?
        params[:q][:s]
      else
        "date_received DESC"
      end
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:rem).permit!
    end
end
