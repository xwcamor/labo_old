class SupervisorsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_select, only: [:new, :edit]
  before_action :set_url_supervisor_active

  # GET/POST /supervisors/search
  def search
    if User.authentication(session[:user_id],35)
      index
      render :index
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end     
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if User.authentication(session[:user_id],35)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /supervisors/1
  # GET /supervisors/1.json
  def show
    if User.authentication(session[:user_id],37)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /supervisors/new
  def new
    if User.authentication(session[:user_id],36)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /supervisors/1/edit
  def edit
    if User.authentication(session[:user_id],38)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /supervisors
  # POST /supervisors.json
  def create
    @supervisor = Supervisor.new(model_params)
    if @supervisor.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to supervisors_path
    else
      flash[:notice] = 'Registro duplicado (Nº Documento).'
      flash[:type_message] = 'danger'
      redirect_to new_supervisor_path  
    end 
  end

  # PATCH/PUT /supervisors/1
  # PATCH/PUT /supervisors/1.json
  def update
    if @supervisor.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to supervisors_path
    else
      flash[:notice] = 'Registro duplicado (Nº Documento).'
      flash[:type_message] = 'danger'
      redirect_to edit_supervisor_path(@supervisor) 
    end
  end
  
  # GET /supervisors/1/delete
  def delete
    if User.authentication(session[:user_id],39)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /supervisors/1
  # DELETE /supervisors/1.json  
  def destroy
    if User.authentication(session[:user_id],39)
      @supervisor.update_attribute(:deleted,1)
      flash[:notice] = 'Registro eliminado.'
      flash[:type_message] = 'danger'    
      redirect_to supervisors_path
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end    
  end

  private
    # Callback Main Model.
    def set_model
      @supervisor = Supervisor.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @query = Supervisor.includes(:country).where("deleted= 0").order("country_id,name ASC").ransack(params[:q])    
      @list_supervisors = @query.result
    end

    # Callback New Model.
    def set_model_new
      @supervisor = Supervisor.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @supervisor = Supervisor.find(params[:supervisor_id])
    end

    # Callback for Select Options.
    def set_select
      @countries = Country.where(deleted: 0).order("name ASC")
    end  

    # Callback for URL active
    def set_url_supervisor_active
      @url_work_plan_more_info_active = 1
      @url_supervisor_active = 1
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:supervisor).permit!
    end
end