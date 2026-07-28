class ImManagement::TransformerPreservationsController < ApplicationController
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

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(45)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /supervisors/1
  # GET /supervisors/1.json
  def show
    if user_permission.include?(45)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /supervisors/new
  def new
    if user_permission.include?(45)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /supervisors/1/edit
  def edit
    if user_permission.include?(45)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /supervisors
  # POST /supervisors.json
  def create
    @main_model = TransformerPreservation.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/transformer_preservations" # Prevent to use back to create
      redirect_to im_management_transformer_preservations_path
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to new_im_management_transformer_preservation_path 
    end 
  end

  # PATCH/PUT /supervisors/1
  # PATCH/PUT /supervisors/1.json
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/transformer_preservations" # Prevent to use back to create
      redirect_to im_management_transformer_preservations_path
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to edit_im_management_transformer_preservation_path(@main_model) 
    end
  end
  
  # GET /supervisors/1/delete
  def delete
    if user_permission.include?(45)
      redirect_on_back_to "/im_management/transformer_preservations" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /supervisors/1
  # DELETE /supervisors/1.json  
  def destroy
    if user_permission.include?(45)
      @main_model.update_attribute(:deleted,1)
      flash[:notice] = 'Registro eliminado.'
      flash[:type_message] = 'danger'    
      redirect_to im_management_transformer_preservations_path
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end    
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = TransformerPreservation.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @list_array = TransformerPreservation.where("deleted= 0") 
    end

    # Callback New Model.
    def set_model_new
      @main_model = TransformerPreservation.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = TransformerPreservation.find(params[:transformer_preservation_id])
    end

    # Callback for Select Options.
    def set_select
      #@countries = Country.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:transformer_preservation).permit!
    end
end