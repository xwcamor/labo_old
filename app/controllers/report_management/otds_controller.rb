class ReportManagement::OtdsController < ApplicationController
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
    if user_permission.include?(66)  
      respond_to do |format|
        format.html
        
        format.xlsx { render xlsx: 'export', filename: "Reporte_OTD_#{Time.now.strftime('%d_%m_%Y')}.xlsx" }

        format.xls { 
          send_data render_to_string(
            :partial=>"report_management/otds/partials/xls_partial_report"),
            :filename => "Reporte_On_Time_Delivery_#{Time.now.strftime("%d_%m_%Y")}.xls"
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
     
      @search_date_ini = params[:search_date_ini].presence || 3.months.ago.beginning_of_month.to_date
      @search_date_end = params[:search_date_end]

 
      @query = RemReport.includes(:oil_type, rem_correlative: [:transformer,rem: [:customer ] ]).ransack(params[:q])   
      @query.deleted_eq =  0
      @query.state = 0 # BLOQUEADO
      
      @query.date_rec_gteq  = @search_date_ini #if @search_date_ini.present?
      @query.date_rec_lteq  = @search_date_end if @search_date_end.present?

      # Order and Pagination
      @list_array = @query.result.order("date_rec DESC").paginate(page: params[:page], per_page: 10 )

      # Export all records
      @export_results = @query.result.order("date_rec DESC")
      
      # Counter for index
      @export_results_count =  @export_results.size
    end
 

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:report).permit!
    end
end