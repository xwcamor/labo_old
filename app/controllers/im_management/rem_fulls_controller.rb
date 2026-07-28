class ImManagement::RemFullsController < ApplicationController
  before_action :authenticate_user

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(40)
      
      @list_array = Rem.includes(:sampler, :customer, :rem_user_signature).where("deleted= 0") 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
  
end