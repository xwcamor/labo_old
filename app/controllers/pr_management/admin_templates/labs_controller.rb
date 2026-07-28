class PrManagement::AdminTemplates::LabsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy  ]
  before_action :set_model_validate, only: [:validate ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_column_names#, only: [:show ]
  before_action :set_url
  before_action :set_nested_url, only: [:show]
  before_action :set_array_nested, only: [:show ]
  before_action :set_select

  # GET/POST /main_url/search
  def search
    index
    render :index
  end

  # GET /main_url 
  # GET /main_url.json 
  def index
    if User.authentication(session[:user_id],33)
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
    @main_model = Lab.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to @main_url.to_s + "/" + @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado (Fecha duplicada).'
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
      redirect_to @main_url.to_s + "/" + @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado (Fecha duplicada).'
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
    redirect_to @main_url.to_s
  end

  # DELETE /main_url/1
  # DELETE /main_url/1.json  
  def validate
    if User.authentication(session[:user_id],36)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end  
  end

  private
    # Callback Display Data on Index View.
    def view_index_data
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id])
      if params[:state].present?
        if params[:state].to_i == 0
          @list_array = Lab.where("deleted=0 AND state=0 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")
          @lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
        else
          @list_array = Lab.where("deleted=0 AND state=1 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")          
          @lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
        end
      else
        @list_array = Lab.where("deleted=0 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")
        @lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
      end
    end
      
    # Callback Main Model.
    def set_model
      @main_model = Lab.find(params[:id])
    end

    # Callback Main Model.
    def set_model_validate
      @main_model = Lab.find(params[:lab_id])
    end

    # Callback New Model.
    def set_model_new
      @main_model = Lab.new
    end
    
    # Callback List Array Nested
    def set_array_nested
      @main_model = Lab.find(params[:id])
      @lab_details = LabDetail.where("deleted=0 AND lab_id = ?",@main_model.id)
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = Lab.find(params[:lab_id])
    end

    # Callback For Select.
    def set_select   
      @lab_detail_types = LabDetailType.where("deleted=0")
    end
    
    # Callback Get URL.
    def set_url
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @main_url =   "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs"
      @admin_url =  "/pr_management/admin_templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs"
      @title = LabCategoryDetail.find(@lab_category_detail.id)
      @main_name = @title.name
      @secondary_name = @title.name
    end

    # Callback Get Nested URL.
    def set_nested_url
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @lab = Lab.find(params[:id]) # Lab ID
      @nested_url = "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s + "/lab_details"      
    end

    # Callback Get Column Names.
    def set_column_names #need change id
      @lab_category_sub_details = LabCategorySubDetail.where("deleted= 0 AND lab_category_detail_id = ?",params[:lab_category_detail_id]).order("num_pos ASC") 
    end
    
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab).permit!
    end
end