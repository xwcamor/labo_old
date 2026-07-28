class ReportManagement::RlabsController < ApplicationController
  before_action :authenticate_user

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(50)  
     
      @search_date_ini = params[:search_date_ini].presence || 3.months.ago.beginning_of_month.to_date
      @search_date_end = params[:search_date_end]


      # Subquery to get the latest rem_report ids for each rem_correlative_id
      subquery = RemReport.select('MAX(id) as id').where("deleted=0").group(:rem_correlative_id).to_sql

      latest_rem_reports = RemReport
                             .joins("INNER JOIN (#{subquery}) AS latest ON rem_reports.id = latest.id")
                             #.includes(:rem_correlative)
                             .includes(:oil_type, rem_correlative: [:transformer,rem: [:customer ] ])
      
      @query = latest_rem_reports.ransack(params[:q])

 
      #@query = RemReport.includes(:oil_type, rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0
      #@query.type_report_eq = 0
      
      @query.date_rec_gteq  = @search_date_ini #if @search_date_ini.present?
      @query.date_rec_lteq  = @search_date_end if @search_date_end.present?

      # Order and Pagination
      @list_array = @query.result.order("rem_correlative_id DESC").paginate(page: params[:page], per_page: 10 )

      # Export all records
      @export_results = @query.result
      
      # Counter for index
      @export_results_count =  @export_results.size

      respond_to do |format|
        format.html
        format.xls { 
          send_data render_to_string(
            :partial=>"report_management/rlabs/partials/xls_partial_report"),
            :filename => "Reporte_análisis_de_laboratorio_#{Time.now.strftime("%d_%m_%Y")}.xls"
          }      
      end       
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  
end