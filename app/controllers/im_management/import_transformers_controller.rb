class ImManagement::ImportTransformersController < ApplicationController  
  before_action :authenticate_user

  # GET /view
  def step1
    if User.authentication(session[:user_id],45)
      @customers = Customer.where("deleted=0 ").order("name ASC")
        
      @query = Customer.ransack(params[:q])
      @query.deleted_eq = 0
      @list_array = @query.result

      @job_remove = ImportTransformer.where("user_id = ?",current_user.id).destroy_all

      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET/POST /view/
  def step2
    if User.authentication(session[:user_id],45)
      if params[:search_customer].present?      
        @search_customer = params[:search_customer]
        @customer = Customer.find(@search_customer)

        @query = ImportTransformer.ransack(params[:q])
        @query.was_upload_eq = 0

        @list_array = @query.result
        @transformer = ImportTransformer.new
        
        @job_remove = ImportTransformer.where("user_id = ?",current_user.id).destroy_all
      else
        redirect_back(fallback_location: step1_im_management_import_transformers_url) 
      end
      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end   
  end

  # GET/POST /view/
  def step2s
    if User.authentication(session[:user_id],45)
      if params[:search_customer].present?
        user_id = current_user.id
        customer_id = params[:search_customer] 
        ImportTransformer.import( params[:file], customer_id, user_id )    
        # begin
        #   @errors = ImportTransformer.import( params[:file], params[:search_customer] )          
        #   if @errors.present? 
        #     render :new;
        #     #redirect_to :back
        #     return; 
        #   end
        #   flash[:notice] = "Transformadores creados."
        #   flash[:type_message] = 'success'      
        #   redirect_to step4_im_management_import_transformers_url
        # rescue
        #    flash[:notice] = "Por favor revisar que los campos: MARCA, TIPO DE ACEITE, TIPO DE EQUIPO, MARCA DE ACEITE, UNIDAD DE MEDIDA ACEITE, TIPO DE CONMUTADOR y SISTEMA DE EXPANSIÓN existan. No olvidar de usar el formato base."
        #    flash[:type_message] = 'danger'     
        #    #redirect_to new_im_management_transformer_upload_url 
        #    #redirect_to :back
        #    #redirect_to step2_im_management_import_transformers_path(params[:search_customer])
        # end
        check_file = ImportTransformer.select("file_id").where("user_id = ? AND customer_id = ?",user_id, customer_id).last
        file_num = check_file.try(:file_id).to_i 

        redirect_to step3_im_management_import_transformers_path(customer_id: params[:search_customer], user_id: user_id, file_id: file_num )
        #redirect_to "/im_management/import_transformers/step3?customer_id=#{customer_id}&user_id=#{user_id}"
      else
        redirect_back(fallback_location: step1_im_management_import_transformers_url) 
      end
      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end   
  end



  # GET/POST /view
  def step3
    if User.authentication(session[:user_id],45)
      if params[:customer_id].present?
        user_id = current_user.id
        customer_id = params[:customer_id] 
        @customer = Customer.find(customer_id)
        @transformer = ImportTransformer.new
        @transformers = Transformer.select(:num_serie).where("deleted=0")

        @query = ImportTransformer.ransack(params[:q])
        @query.was_upload_eq = 0
        @query.customer_id_eq = customer_id
        @query.num_serie_not_in = @transformers.pluck(:num_serie)
        @list_array = @query.result
      else
        redirect_back(fallback_location: step1_im_management_import_transformers_url) 
      end
      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end



  # GET/POST /view
  def step4
    if User.authentication(session[:user_id],45)
      if params[:customer_id].present?
        user_id = current_user.id
        customer_id = params[:customer_id] 
        @customer = Customer.find(customer_id)
        @transformers = Transformer.select(:num_serie).where("deleted=0")

        @query = ImportTransformer.ransack(params[:q])
        @query.was_upload_eq = 0
        @query.customer_id_eq = customer_id
        @query.user_id_eq = current_user.id
        @list_array = @query.result
        
        @errors = [] 
        @list_array.each do |array|
          @mark = Mark.find_by(deleted: 0, name: array.mark)
          @oil_type = OilType.find_by(deleted: 0, name: array.oil_type) 
          @transformer_type = TransformerType.find_by(deleted: 0, name: array.transformer_type)
          @transformer_oil_mark = TransformerOilMark.find_by(deleted: 0, name: array.transformer_oil_mark) 
          @transformer_oil_unit = TransformerOilUnit.find_by(deleted: 0, name: array.transformer_oil_unit)
          @conmutation_type = ConmutationType.find_by(deleted: 0, name: array.conmutation_type)
          @transformer_preservation = TransformerPreservation.find_by(deleted: 0, name: array.transformer_preservation)

          transformer = Transformer.new
          transformer.customer_id = params[:customer_id] 
          transformer.location = array.location 
          transformer.num_serie = array.num_serie.delete(" \t\r\n") 
          transformer.num_tag = array.num_tag 
          transformer.num_ten = array.num_ten 
          transformer.num_pot = array.num_pot 
          transformer.age = array.age 
          transformer.oil_qty = array.oil_qty 
          transformer.mark_id =  @mark.id
          transformer.oil_type_id = @oil_type.id
          transformer.transformer_type_id = @transformer_type.id
          transformer.transformer_oil_mark_id = @transformer_oil_mark.id
          transformer.transformer_oil_unit_id = @transformer_oil_unit.id
          transformer.conmutation_type_id = @conmutation_type.id
          transformer.transformer_preservation_id = @transformer_preservation.id 
          transformer.save

          if transformer.save
            # stuff to do on successful save 
          else
            transformer.errors.full_messages.each do |message|
              @errors << "<strong>La Serie: #{transformer.num_serie} con el Tag: #{transformer.num_tag} ya existe.</strong>".html_safe
            end
          end
        end
        #redirect_to "/im_management/import_transformers/steps_done"

      else
        redirect_back(fallback_location: step1_im_management_import_transformers_url) 
      end
      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /view
  def steps_done
    if user_permission.include?(45)
      redirect_on_back_to "/im_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end



  # GET/POST /supervisors/search
  def search
    @search_customer = params[:search_customer]
    redirect_to new_im_management_customer_import_transformer_path(params[:search_customer])
    redirect_on_back_to "/im_management/import_transformers" # Prevent to use back to create
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if User.authentication(session[:user_id],45)
      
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
    redirect_on_back_to "/im_management/import_transformers" # Prevent to use back to create
  end


  # PATCH/PUT /
  def create
    redirect_on_back_to "/im_management/import_transformers" # Prevent to use back to create

    customer_id = params[:customer_id] 

    begin
      @errors = ImportTransformer.import( params[:file], params[:customer_id] )          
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
       redirect_to new_im_management_customer_import_transformer_path(params[:customer_id])
    end
  end


  private
    # Only allow a list of trusted parameters through.
    def model_params
      params.require(:import_transformer).permit!
    end
end
