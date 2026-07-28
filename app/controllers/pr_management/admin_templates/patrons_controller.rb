class PrManagement::Templates::PatronsController < ApplicationController
  before_action :authenticate_user
  before_action :set_model, only: [ :edit, :update ]
  before_action :set_column_names, only: [ :edit, :update ]

  # GET /main_url/1/edit
  def edit
    if User.authentication(session[:user_id],31)
      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # PATCH/PUT /main_url/1
  # PATCH/PUT /main_url/1.json
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to "/pr_management/templates/lab_category_details/" + @main_model.id.to_s + "/labs"
    else
      flash[:notice] = 'Error al Guardar los datos'
      flash[:type_message] = 'danger'
      redirect_to "/pr_management/templates/lab_category_details/" + @main_model.id.to_s + "/edit"
    end
  end

  private  
    # Callback Main Model.
    def set_model
      @main_model = LabCategoryDetail.find(params[:id])
    end
    
    # Callback for Column Names.
    def set_column_names
      @lab_category_sub_details = LabCategorySubDetail.where("deleted= 0 AND is_reuse=1 AND lab_category_detail_id = ?",@main_model.id).order("num_pos ASC") 
    end
     
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab_category_detail).permit!  #model name
    end
end