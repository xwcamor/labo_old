class JsonManagement::TrappImportTransformersController < ApplicationController
  before_action :authenticate_user
  layout :false
   
  # GET/POST /json_management/trapp_import_transformers
  def index
    if user_permission.include?(60)
      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      @list_array = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).where("deleted=0 AND num_serie NOT IN (?)",@trapp_transformers.pluck(:num_serie))

      #@trapp_transformers = "select num_serie from tr_app_development.transformers where deleted=0"      
      #@list_array = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).where("deleted=0 AND num_serie NOT IN (#{@trapp_transformers})")
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET/POST /json_management/trapp_import_transformers/customer_id
  def show
    if user_permission.include?(60)
      @trapp_transformers = TransformerTrapp.select(:num_serie).where("deleted=0")
      @list_array = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).where("deleted=0 AND num_serie NOT IN (?) AND customer_id = ?", @trapp_transformers.pluck(:num_serie), params[:id] )

      #@trapp_transformers = "select num_serie from tr_app_development.transformers where deleted=0"
      #@list_array = Transformer.includes(:customer,:mark,:transformer_type,:oil_type,:conmutation_type,:transformer_preservation).where("deleted=0 AND num_serie NOT IN (#{@trapp_transformers}) AND customer_id = ?", params[:id] )

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = "red"
      redirect_to [:user_management,:authentications]
    end      
  end

  
end