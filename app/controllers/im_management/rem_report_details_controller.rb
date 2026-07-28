class ImManagement::RemReportDetailsController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [ :edit, :update ]

  # GET /url/1/small_diagnostic
  def edit
    if User.authentication(session[:user_id],42)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
  # PATCH/PUT /url/1
  def update
    if @main_model_detail.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to im_management_rem_report_add_details_path(@main_model_detail.rem_report_id) # Prevent to use back to create
      redirect_to im_management_rem_report_add_details_path(@main_model_detail.rem_report_id)
    else#/im_management/rem_reports/719/add_details
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to im_management_rem_report_add_details_path(@main_model_detail.rem_report_id)
    end
  end
  
  private
    # Callback Main Model.
    def set_model
      @main_model_detail = RemReportDetail.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:rem_report_detail).permit!
    end  
end 