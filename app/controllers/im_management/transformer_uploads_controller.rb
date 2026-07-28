class ImManagement::TransformerUploadsController < ApplicationController  
  before_action :authenticate_user

  # GET/POST /supervisors/search
  def search
    @search_customer = params[:search_customer]
    redirect_to new_im_management_customer_transformer_upload_path(params[:search_customer])
    redirect_on_back_to "/im_management/transformer_uploads" # Prevent to use back to create
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(45)
      
      @customers = Customer.where("deleted=0").order("name ASC")

      @search_customer = params[:search_customer]

      @query = Customer.ransack(params[:q])   
      @query.deleted_eq =  0
      @query.name_eq = @search_customer

      @list_array =  @query.result   

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
   
  # GET /
  def new
    @customers = Customer.where("deleted=0").order("name ASC")
    @transformer = Transformer.new
    redirect_on_back_to "/im_management/transformer_uploads" # Prevent to use back to create
  end


  # PATCH/PUT /
  def create
    redirect_on_back_to "/im_management/transformer_uploads" # Prevent to use back to create

    customer_id = params[:customer_id] 

    begin
      @errors = Transformer.import( params[:file], params[:customer_id] )          
      if @errors.present? 
        render :new;
        return; 
      end
      flash[:notice] = "Transformadores creados."
      flash[:type_message] = 'success'      
      redirect_to "/im_management/transformers"   
    rescue
       flash[:notice] = "Por favor revisar que los campos: MARCA, TIPO DE ACEITE, TIPO DE EQUIPO, MARCA DE ACEITE, UNIDAD DE MEDIDA ACEITE, TIPO DE CONMUTADOR y SISTEMA DE EXPANSIÓN existan. No olvidar de usar el formato base."
       flash[:type_message] = 'danger'     
       #redirect_to new_im_management_transformer_upload_url 
       redirect_to new_im_management_customer_transformer_upload_path(params[:customer_id])
    end
  end


  private
    # Only allow a list of trusted parameters through.
    def model_params
      params.require(:transformer).permit!
    end
end
