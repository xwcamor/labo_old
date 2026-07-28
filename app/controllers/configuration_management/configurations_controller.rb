class ConfigurationManagement::ConfigurationsController < ApplicationController
  before_action :authenticate_user	

  # GET /configuration_management/configurations
  # GET /configuration_management/configurations.json 
  def index
    if user_permission.include?(24)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

end