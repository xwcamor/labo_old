class ImManagement::ReportsController < ApplicationController
  before_action :authenticate_user

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
   if user_permission.include?(40)

      @search_date_ini = params[:search_date_ini].presence || 3.months.ago.beginning_of_month.to_date
      @search_date_end = params[:search_date_end]

      #list_array = RemReport.includes(:rem_report_reason, rem_correlative: [rem: [:customer] ] ).where("deleted= 0 AND type_report = 0") 
      
      @query = RemReport.includes(:rem_report_reason, rem_correlative: [rem: [:customer] ] ).ransack(params[:q])   
      @query.deleted_eq =  0     
      @query.type_report_eq =  0     
      @query.date_rec_gteq  = @search_date_ini #if @search_date_ini.present?
      @query.date_rec_lteq  = @search_date_end if @search_date_end.present?


      # Order and Pagination
      @list_array = @query.result.order("id DESC").paginate(page: params[:page], per_page: 10 )
       
      # Export all records
      @export_results = @query.result
      
      # Counter for index
      @export_results_count =  @export_results.size

      respond_to do |format|
        format.html
        format.xls { 
          send_data render_to_string(
            :partial=>"im_management/reports/partials/xls_partial_report"),
            :filename => "Listado_de_reportes_#{Time.now.strftime("%d_%m_%Y")}.xls"
          }      
      end 

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
 
end