class PrManagement::Templates::PatronTendencesController < ApplicationController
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
      redirect_to "/pr_management/templates/lab_category_details/" + @main_model.id.to_s + "/tendences"
    else
      flash[:notice] = 'Error al Guardar los datos'
      flash[:type_message] = 'danger'
      redirect_to "/pr_management/templates/lab_category_details/" + @main_model.id.to_s + "/tendences"
    end
  end

  private  
    # Callback Main Model.
    def set_model
      @main_model = PatronTendence.find(params[:id])
    end
    
    # Callback for Column Names.
    def set_column_names
     
    end
     
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:patron_tendence).permit!  #model name
    end
end