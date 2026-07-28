class PrManagement::Configurations::CategorySubdetailsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_url
  before_action :set_select

  # GET/POST /main_url/search
  def search
    index
    render :index
  end

  # GET /main_url 
  # GET /main_url.json 
  def index
    if User.authentication(session[:user_id],14)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /main_url/new
  def new
    if User.authentication(session[:user_id],14)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /main_url/1
  # GET /main_url/1.json
  def show
    if User.authentication(session[:user_id],14)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /main_url/1/edit
  def edit
    if User.authentication(session[:user_id],14)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
  
  # GET /main_url/1/delete
  def delete
    if User.authentication(session[:user_id],14)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /main_url
  # POST /main_url.json
  def create
    @main_model = LabCategorySubDetail.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to @main_url.to_s + "/"+ @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado (Nombre duplicada).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/new"
    end 
  end

  # PATCH/PUT /main_url/1
  # PATCH/PUT /main_url/1.json
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to @main_url.to_s + "/"+ @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado (Nombre duplicada).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/new"
    end
  end

  # DELETE /main_url/1
  # DELETE /main_url/1.json  
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to @main_url.to_s
  end


  private
    # Callback Display Data on Index View.
    def view_index_data
      @list_array = LabCategorySubDetail.where("deleted= 0") 
    end
      
    # Callback Main Model.
    def set_model
      @main_model = LabCategorySubDetail.find(params[:id])
    end

    # Callback New Model.
    def set_model_new
      @main_model = LabCategorySubDetail.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = LabCategorySubDetail.find(params[:category_subdetail_id]) # param according controller name
    end

    # Callback for Select.
    def set_select
      @category_details = LabCategoryDetail.where("deleted=0")
      @category_sub_detail_types = LabCategorySubDetailType.where("deleted=0")
    end

    def set_url
      @main_url = "/pr_management/configurations/category_subdetails"
      @main_name = "Columnas de los Módulos"
      @secondary_name = "Columna del Módulo"
    end
     
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab_category_sub_detail).permit!  #model name
    end
end