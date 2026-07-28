class PrManagement::Templates::LabDetailsController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_url_for_new, except: [:edit]
  before_action :set_url_for_edit, only: [:edit]
  before_action :set_column_names, only: [:new,:edit]  
  before_action :set_select #,only: [:new]  #, except: [:edit]
 

  # GET/POST /main_url/search
  def search
    index
    render :index
  end

  # GET /main_url 
  # GET /main_url.json 
  def index
    if User.authentication(session[:user_id],34)
      @search_num = params[:search_num]

      @query = LabSubDetail.ransack(params[:q])   
      @query.deleted_eq =  0

      @query.lab_detail_deleted_eq =  0
      @query.lab_detail_lab_detail_type_id_eq =  2

      @query.lab_detail_lab_deleted_eq =  0
      @query.lab_detail_lab_lab_category_detail_id_eq =  params[:lab_category_detail_id]
      @query.name_eq  = @search_num if @search_num.present?

      @list_array =  @query.result
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /main_url/new
  def new
    if User.authentication(session[:user_id],34)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /main_url/1
  # GET /main_url/1.json
  def show
    if User.authentication(session[:user_id],35)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /main_url/1/edit
  def edit
    if User.authentication(session[:user_id],36)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
  
  # GET /main_url/1/delete
  def delete
    if User.authentication(session[:user_id],37)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /main_url
  # POST /main_url.json
  def create
    @main_model = LabDetail.new(model_params)
    if @main_model.save
      flash[:notice] = 'El Nº de Muestra se encuentra creado correctamente.'
      flash[:type_message] = 'success'
      redirect_to @lab_url.to_s
    else
      flash[:notice] = 'El Nº de Muestra ya existe (Tipo Muestra).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/new"
    end 
  end

  # PATCH/PUT /main_url/1
  # PATCH/PUT /main_url/1.json
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'El Nº de Muestra se encuentra actualizado.'
      flash[:type_message] = 'success'
      redirect_to @lab_url.to_s
    else
      flash[:notice] = 'El Nº de Muestra ya existe (Tipo Muestra).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/" + @main_model.id.to_s + "/edit"
    end
  end

  # DELETE /main_url/1
  # DELETE /main_url/1.json  
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to @lab_url.to_s #+ "/" + @main_model.id.to_s
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = LabDetail.find(params[:id])
    end

    # Callback New Model.
    def set_model_new
      @main_model = LabDetail.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = LabDetail.find(params[:lab_detail_id])
    end
    
     # Callback Get Param lab_detail_type_id
    def set_select
       @lab_detail_types = LabDetailType.where("deleted=0")
    end
    
    # Callback Get URL.
    def set_url_for_new
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @lab = Lab.find(params[:lab_id]) # Lab ID
      @main_url = "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s + "/lab_details"      
      @lab_url =  "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s
    end

    # Callback Get URL.
    def set_url_for_edit
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @lab = Lab.find(params[:lab_id]) # Lab ID
      @main_url = "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s + "/lab_details/" + params[:id].to_s
      @lab_url =  "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s
    end

    # Callback Select Opions.
    def set_column_names #need change id
      @lab_category_sub_details = LabCategorySubDetail.where("deleted= 0 AND lab_category_detail_id = ?",params[:lab_category_detail_id]).order("num_pos ASC") 
    end
    
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab_detail).permit!
    end
end