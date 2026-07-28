class ReportManagement::EntsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index,:search]
 

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(54)  
      respond_to do |format|
        format.html
        format.xls { 
          send_data render_to_string(
            :partial=>"report_management/ents/partials/xls_partial_report"),
            :filename => "Reporte_entregas_#{Time.now.strftime("%d_%m_%Y")}.xls"
          }      
      end       
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  private
    # Callback Display Data on Index View.
    def view_index_data
    #@list_array = Rem.includes(:sampler, :customer, :rim_user_signature).where("deleted= 0") 
      @search_os = params[:num_os]
      @search_correlative = params[:num_correlative]
      @search_serie = params[:num_serie]
      @search_task = params[:num_task]
      @search_test = params[:num_test]
      @search_priority = params[:num_priority]
      @search_date_ini = params[:search_date_ini].presence || 3.months.ago.beginning_of_month.to_date
      @search_date_end = params[:search_date_end]

      @query = Rem.includes(:sampler, :customer, :rem_user_signature).ransack(params[:q])   
      @query.deleted_eq =  0
      #@hola = @query.date_received
      @query.date_received2_gteq  = @search_date_ini #if @search_date_ini.present?
      @query.date_received2_lteq  = @search_date_end if @search_date_end.present?

      @query.rem_correlatives_rem_reports_state_eq =  0   

      @query.num_os_blank =  true                 if @search_os.to_i == 1   
      @query.correlative_confirmed_eq =  0        if @search_correlative.to_i == 1 

      @query.rem_correlatives_pending_tr_eq = 1   if @search_serie.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_serie.to_i == 1  

      @query.rem_correlatives_pending_tk_eq = 1   if @search_task.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_task.to_i == 1  

      @query.rem_correlatives_pending_va_eq = 1   if @search_test.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_test.to_i == 1   

      @query.rem_correlatives_is_urgent_eq =  1   if @search_priority.to_i == 1 
      @query.rem_correlatives_pending_va_eq = 1   if @search_priority.to_i == 1 
      @query.rem_correlatives_deleted_eq = 0      if @search_priority.to_i == 1 

      # Order and Pagination
      @list_array = @query.result.order("date_received DESC").paginate(page: params[:page], per_page: 10 )

      # Export all records
      @export_results = @query.result
      
      # Counter for index
      @export_results_count =  @export_results.size
    end
 

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:report).permit!
    end
end