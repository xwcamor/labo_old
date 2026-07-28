class ConditionsManagement::FiquisController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_select, only: [:new, :edit]

  # GET /supervisors/1
  # GET /supervisors/1.json
  def show
    if User.authentication(session[:user_id],40)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /supervisors/1/edit
  def edit
    if User.authentication(session[:user_id],40)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

   
  # PATCH/PUT /supervisors/1
  # PATCH/PUT /supervisors/1.json
  def update
    if @main_model.update(model_params)
      #flash[:notice] = 'Registro actualizado.'
      #flash[:type_message] = 'success'
      redirect_to conditions_management_fiqui_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado.'
      flash[:type_message] = 'danger'
      redirect_to conditions_management_fiqui_path(@main_model.id)
    end
  end
   
  private
    # Callback Main Model.
    def set_model
      @main_model = RemReportDetail.find(params[:id])
    end
  
    # Callback for Select Options.
    def set_select
      #@countries = Country.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:rem_report_detail).permit!
    end
end