class ImManagement::RemCorrelativesController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [  :edit, :update , :destroy ]
  before_action :set_select, only: [ :edit]
  before_action :set_model_delete, only: [:delete]

  # GET /supervisors/1/edit
  def show
    if user_permission.include?(40)
       @main_model = RemCorrelative.find(params[:id])
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /supervisors/1/edit
  def delete
    if user_permission.include?(40)      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /supervisors/1
  # DELETE /supervisors/1.json  
  def destroy
    if user_permission.include?(40)
      @main_model.update_columns(:deleted => 1,:comment_deleted=> params[:comment] )
      flash[:notice] = 'Registro eliminado.'
      flash[:type_message] = 'danger'    
      redirect_to im_management_rem_path(@main_model.rem_id)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end    
  end


  # GET /supervisors/1/edit
  def print_correlative
    
    if user_permission.include?(40)
      render :layout => false     
       @main_model = RemCorrelative.find(params[:rem_correlative_id])
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /supervisors/1/edit
  def edit
    if user_permission.include?(40)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
 
   # GET /supervisors/1/edit
  def edit_jobs
    if user_permission.include?(40)
      @main_model = RemCorrelative.find(params[:rem_correlative_id])
      #@list_jobs = RemJob.where("deleted=0 AND rem_correlative_id = ?",@main_model.id)
      @list_jobs = LabCategoryDetail.includes([:lab_category_detail_type]).where("deleted=0").order("num_pos ASC")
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
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to im_management_rem_path(@main_model.rem_id)
    else
      flash[:notice] = 'Registro duplicado.'
      flash[:type_message] = 'danger'
      redirect_to edit_im_management_rem_path(@main_model.rem_id) 
    end
  end

   # GET /supervisors/1/edit
  def add_details
    if user_permission.include?(40)
      @main_model = RemCorrelative.find(params[:rem_correlative_id])
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = RemCorrelative.find(params[:id])
    end
  
    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = RemCorrelative.find(params[:rem_correlative_id])
    end

    # Callback for Select Options.
    def set_select
      @rem = Rem.find(@main_model.rem_id)
      @transformers = Transformer.where("deleted=0 AND customer_id = ?", @rem.customer_id)
      @all_transformers = Transformer.select(:id,:num_serie).where("deleted=0")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:rem_correlative).permit!
    end
end