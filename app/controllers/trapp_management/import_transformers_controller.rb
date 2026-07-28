class TrappManagement::ImportTransformersController < ApplicationController
  before_action :authenticate_user
 
  # GET /view
  def step1
    if user_permission.include?(60)
      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      @transformers = Transformer.distinct(:customer_id).where("deleted=0 AND num_serie NOT IN (?)",  @trapp_transformers.pluck(:num_serie) ) 
      @customers = Customer.where("deleted=0 AND id IN (?)", @transformers.pluck(:customer_id)).order("name ASC")

      #@tr_app_transformes = "SELECT tr_app_development.transformers.num_serie as trapp_series FROM tr_app_development.transformers WHERE deleted=0"
      #@transformers = "select customer_id from lab_app_development.transformers where deleted=0 AND num_serie NOT IN (#{@tr_app_transformes})"
      #@customers = Customer.find_by_sql("select * from tr_app_development.customers where deleted=0 AND id IN (#{@transformers}) order by name ASC")

      @query = Customer.ransack(params[:q])
      @query.deleted_eq = 0
      @list_array = @query.result
      redirect_on_back_to "/trapp_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end


  # GET/POST /view/
  def step2
    if user_permission.include?(60)
      if params[:search_customer].present?      
        @search_customer = params[:search_customer]

        @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")

        @query = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).ransack(params[:q])
        @query.deleted_eq = 0
        @query.num_serie_not_in = @trapp_transformers.pluck(:num_serie)
        @query.customer_id = @search_customer if @search_customer.to_i > 0

        @list_array = @query.result
      else
        redirect_back(fallback_location: step1_trapp_management_import_transformers_url) 
      end
      redirect_on_back_to "/trapp_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end   
  end


  # GET/POST /view
  def step3
    if user_permission.include?(60)
      if params[:transformer_ids].present?
        @search_tramsformers = params[:transformer_ids] 

        @query = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).ransack(params[:q])
        @query.deleted_eq = 0
        @query.id_in = @search_tramsformers  

        @list_array = @query.result
      else
      
        redirect_back(fallback_location: step1_trapp_management_import_transformers_url) 
      end
      redirect_on_back_to "/trapp_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

# GET/POST /view
def step4
  if user_permission.include?(60)
    if params[:transformer_ids].present?
      @search_transformers = params[:transformer_ids]
      @query = Transformer.includes(:customer, :mark, :transformer_type, :oil_type, :conmutation_type, :transformer_preservation).ransack(params[:q])
      @query.deleted_eq = 0
      @query.id_in = @search_transformers

      @list_array = @query.result

      @list_array.each do |array|
        begin
          customer_substation_name = array.location
          customer_id = array.customer_id

          customer_location = find_customer_location(customer_id)
          customer_area = find_customer_area(customer_id, customer_location.id)
          customer_substation = find_customer_substation(customer_id, customer_area.id, customer_substation_name)

          transformer_trapp = build_transformer_trapp(array, customer_substation.id)

          if transformer_trapp.save!
            ChromatographicalDuval.create!(transformer_id: transformer_trapp.id)
            ChromatographicalDgaDiag.create!(transformer_id: transformer_trapp.id)
          end
        rescue => e
          flash[:error] = "Error saving transformer: #{e.message}"
          flash[:notice] = "Registro Duplicado."
          flash[:type_message] = "danger"          
          redirect_to "/trapp_management/import_transformers/step1" and return
        end
      end

      redirect_to "/trapp_management/import_transformers/steps_done"
    else
      redirect_back(fallback_location: step1_trapp_management_import_transformers_url)
    end
  else
    flash[:notice] = "No tienes acceso."
    flash[:type_message] = "red"
    redirect_to [:user_management, :authentications]
  end
end


  # GET/POST /view
  def steps_done
    if user_permission.include?(60)
      redirect_on_back_to "/trapp_management/import_transformers/step1" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end



  private

  def find_customer_location(customer_id)
    CustomerLocation.find_by(name: "-", customer_id: customer_id, deleted: 0)
  end

  def find_customer_area(customer_id, customer_location_id)
    CustomerArea.find_by(name: "-", customer_id: customer_id, deleted: 0, customer_location_id: customer_location_id)
  end

  def find_customer_substation(customer_id, customer_area_id, customer_substation_name)
    CustomerSubstation.find_by(name: customer_substation_name, customer_id: customer_id, deleted: 0, customer_area_id: customer_area_id)
  end

  def build_transformer_trapp(array, customer_substation_id)
    TransformerTrapp.new(
      customer_substation_id: customer_substation_id,
      num_serie: array.num_serie.delete(" \t\r\n"),
      num_tag: array.num_tag,
      num_vol: array.num_ten.split('/').map(&:to_f).max,
      num_pot: array.num_pot.split('/').map(&:to_f).max,
      age: array.age,
      mark_id: array.mark_id,
      transformer_type_id: array.transformer_type.str_transformer_type_id_trapp,
      oil_type_id: array.oil_type_id,
      conmutation_type_id: array.conmutation_type_id,
      transformer_preservation_id: array.transformer_preservation_id,
      connection_type_id: 16, # conexion otros
      num_health: 0,
      state_health: "Muy Malo",
      color_health: "red",
      deleted: 0
    )
  end







end