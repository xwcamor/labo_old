class AuditManagement::AuditsController < ApplicationController
  before_action :authenticate_user

  # GET/POST /url/search
  def search
    index
    render :index
  end

  ## GET /url
  def index
    if User.authentication(session[:user_id],24)
      # selectboxes
      @users = User.select("id,name,lastname1,lastname2").where("deleted=0")

      # Parameters search
      @search_user = params[:search_user]
      @search_parameters = params[:search_parameters]
      @search_date_ini = params[:search_date_ini]
      @search_date_end = params[:search_date_end]            
        
      # Begin RANSACK
      @query = Audit.ransack(params[:q])

      # Additional Cnditions
      @query.user_id_gt = 0
      @query.user_id_eq = @search_user if @search_user.to_i > 0
      @query.audited_changes_i_cont_all = @search_parameters.to_s if @search_parameters.present?
      @query.created_at_gteq = @search_date_ini  if @search_date_ini.present?
      @query.created_at_lteq = @search_date_end  if @search_date_end.present?
     
      # Order and Pagination
      @list_array = @query.result(distinct: true).order("id DESC").paginate(page: params[:page] )

      # Export all records
      @export_results = @query.result(distinct: true)
      @export_results_count =  @export_results.size

      respond_to do |format|
        format.html
        format.xls { 
          send_data render_to_string(
            :partial=>"audit_management/audits/partials/xls_records"),
            :filename => "Reporte_de_auditoría_#{Time.now.strftime("%d_%m_%Y")}.xls"
          }
        #format.xlsx {render xlsx: 'download',filename: "reporte.xlsx"}
      end      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end  	
  end
end