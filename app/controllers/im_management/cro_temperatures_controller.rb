class ImManagement::CroTemperaturesController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_select, only: [:new, :edit]

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /url
  def index
    if user_permission.include?(64)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/1
  def show
    if user_permission.include?(64)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /url/new
  def new
    if user_permission.include?(64)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if user_permission.include?(64)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /url
  def create
    @main_model = CroTemperature.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/cro_temperatures" # Prevent to use back to create
      redirect_to im_management_cro_temperatures_path
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to new_im_management_cro_temperature_path 
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/cro_temperatures" # Prevent to use back to create
      redirect_to im_management_cro_temperatures_path
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to edit_im_management_cro_temperature_path (@main_model) 
    end
  end
  
  # GET /supervisors/url/delete
  def delete
    if user_permission.include?(64)
      redirect_on_back_to "/im_management/cro_temperatures" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /url/1
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to im_management_cro_temperatures_path
  end

  # GET /url/1.json
  def data_json
    @list_array = CroTemperature.where("deleted=0").order("date_temperature DESC") 
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = CroTemperature.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @url_html = "/im_management/cro_temperatures/"
      @url_json = "/im_management/cro_temperatures/data_json.json"      
      @list_array = CroTemperature.where("deleted= 0").order("date_temperature DESC")  
    end

    # Callback New Model.
    def set_model_new
      @main_model = CroTemperature.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = CroTemperature.find(params[:cro_temperature_id])
    end

    # Callback for Select Options.
    def set_select
      #@countries = Country.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:cro_temperature).permit!
    end
end