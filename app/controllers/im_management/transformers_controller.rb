class ImManagement::TransformersController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_select, only: [:new, :edit]

  # GET/POST /url/search
  def search
    index
    render :index
  end

  # GET /url
  def index
    if user_permission.include?(45) 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/1
  def show
    if user_permission.include?(45) 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /url/new
  def new
    if user_permission.include?(45) 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if user_permission.include?(45) 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /url
  def create
    @main_model = Transformer.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/transformers" # Prevent to use back to create
      redirect_to im_management_transformers_path
    else
      flash[:notice] = 'Registro duplicado (Nº Serie).'
      flash[:type_message] = 'danger'
      redirect_to new_im_management_transformer_path 
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/transformers" # Prevent to use back to create
      redirect_to im_management_transformers_path
    else
      flash[:notice] = 'Registro duplicado (Nº Serie).'
      flash[:type_message] = 'danger'
      redirect_to edit_im_management_transformer_path (@main_model) 
    end
  end
  
  # GET /url/1/delete
  def delete
    if user_permission.include?(45) 
      redirect_on_back_to "/im_management/transformers" # Prevent to use back to create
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
    redirect_to im_management_transformers_path
  end

  # GET /url/1.json
  def data_json
    @list_array = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:transformer_oil_mark,:conmutation_type,:transformer_preservation ).where("deleted= 0") 
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = Transformer.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @url_html = "/im_management/transformers/"
      @url_json = "/im_management/transformers/data_json.json"      
      @list_array = Transformer.where("deleted= 0") 
    end

    # Callback New Model.
    def set_model_new
      @main_model = Transformer.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = Transformer.find(params[:transformer_id])
    end

    # Callback for Select Options.
    def set_select
      @customers = Customer.where(deleted: 0).order("name ASC")
      @transformer_makers = Mark.where(deleted: 0).order("name ASC")
      @transformer_types = TransformerType.where(deleted: 0).order("name ASC")
      @transformer_expansions = TransformerPreservation.where(deleted: 0).order("name ASC")
      @transformer_points = TransformerPoint.where(deleted: 0).order("name ASC")
      @transformer_switches = ConmutationType.where(deleted: 0).order("name ASC")
      @transformer_oil_types = OilType.where(deleted: 0).order("name ASC")
      @transformer_oil_marks = TransformerOilMark.where(deleted: 0).order("name ASC")
      @transformer_oil_units = TransformerOilUnit.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:transformer).permit!
    end
end