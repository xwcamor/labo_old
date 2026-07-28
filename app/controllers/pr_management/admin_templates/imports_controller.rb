class PrManagement::Templates::ImportsController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_url

  # new form
  def new
    if User.authentication(session[:user_id],34)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # show form
  def show
    if User.authentication(session[:user_id],34)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
  
  # edit form
  def edit
    if User.authentication(session[:user_id],34)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end 
  end
  
  # creae form
  def create
    @main_model = LabFile.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado'
      flash[:type_message] = 'success'      
      redirect_to pr_management_templates_import_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado.'
      flash[:type_message] = 'danger'      
      redirect_to new_pr_management_templates_import_path  
    end
  end
  
  # update form
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado'
      flash[:type_message] = 'success'
      redirect_to "/pr_management/templates/lab_category_details/" + @main_model.lab_category_detail_id.to_s + "/labs/" + @main_model.lab_id.to_s + "/lab_details/new?lab_detail_type_id=1&lab_file_id=" + @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado.'
      flash[:type_message] = 'danger'
      redirect_to pr_management_templates_import_path(@main_model.id)
    end    
  end

  private
 
    # Callback Main Model.
    def set_model
      @main_model = LabFile.find(params[:id])
    end

    # Callback New Model.
    def set_model_new
      @main_model = LabFile.new
    end 

    def set_url
      @main_url = "/pr_management/templates/imports"	
      @close_url = "/pr_management/templates/lab_category_details/" + params[:lab_category_detail_id].to_s + "/labs/" + params[:lab_id].to_s
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab_file).permit!  #model name
    end
end