class UserManagement::UsersController < ApplicationController
  before_action :authenticate_user
  before_action :set_model,  only: [:show, :edit, :update, :destroy]
  before_action :set_select, only: [:new, :edit, :create, :update]

  # GET /user_management/users
  # GET /user_management/users.json 
  def index
    if user_permission.include?(2)
       @user_permission = user_permission
       @list_users = User.includes(:profile,:country).where('deleted = 0 and id NOT IN (1)')
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /user_management/users/1
  # GET /user_management/users/1.json 
  def show
    if User.authentication(session[:user_id],4)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /user_management/users/new
  def new  
    if User.authentication(session[:user_id],3)
      @user = User.new
      @customers = Customer.where(deleted: 0)
      @countries = Country.where(deleted: 0)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /user_management/users/1/edit
  def edit
    if User.authentication(session[:user_id],5)
      @customers = Customer.where(deleted: 0)
      @countries = Country.where(deleted: 0)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # POST /user_management/users
  # POST /user_management/users.json
  def create
    @user = User.new(model_params)
    if @user.save
      #update_authentication_token(@user, nil)
      @user.signed_up_on = DateTime.now
      @user.last_signed_in_on = @user.signed_up_on
      #@user.company_id = 1
      @user.deleted = 0
      @user.save
      UserManagement::UserMailers.welcome_email(@user).deliver_now  #or delive_later
 
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to [:user_management,:users]
    else
      flash[:notice] = 'Error al crear.'
      flash[:type_message] = 'danger'
      redirect_to new_user_management_user_path
    end
  end

  # PATCH/PUT /user_management/users/1
  # PATCH/PUT /user_management/users/1.json
  def update
    @customers = Customer.where(deleted: 0)
    @countries = Country.where(deleted: 0)    
    @user = User.find(params[:id])
    if @user.update(model_params)
      if params[:user][:real_password].present?
        UserManagement::UserMailers.changed_password(@user).deliver
      end
     

      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to [:user_management,:users]
    else
      flash[:notice] = 'Error al actualizar.'
      flash[:type_message] = 'danger'
      redirect_to edit_user_management_user_path(@user.id)
    end
  end
  
  # DELETE /user_management/users/1
  # DELETE /user_management/users/1.json
  def destroy
    if User.authentication(session[:user_id],6)
      if params[:id].to_i!=1
        if @user.update_attribute(:deleted,1)
          flash[:notice] = "Registro eliminado."
          flash[:type_message] = 'success'
          redirect_to [:user_management,:users]
        else
          flash[:notice] = "Error al eliminar."
          flash[:type_message] = 'danger'
          redirect_to [:user_management,:users]
        end
      else
        flash[:notice] = "No puedes eliminar al administrador principal."
        flash[:type_message] = 'danger'
        redirect_to [:user_management,:users]
      end
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  ####################################################
  def update_authentication_token(user, remember_me)
    if remember_me == 1
      # create an authentication token if the user has clicked on remember me
      auth_token = SecureRandom.urlsafe_base64
      user.authentication_token = auth_token
      cookies.permanent[:auth_token] = auth_token
    else              # nil or 0
      # if not, clear the token, as the user doesn't want to be remembered.
      user.authentication_token = nil
      cookies.permanent[:auth_token] = nil
    end
  end

  # PATCH/PUT /user_management/users/1
  # PATCH/PUT /user_management/users/1.json
  def change_password
    if User.authentication(session[:user_id],7) 
      @user = User.find(params[:user_id])
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
 
  private
    # Use callbacks to share common setup or constraints between actions.
    def set_model
      @user = User.find(params[:id])
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_select
      if current_user.id == 1
        @profiles = Profile.order('name ASC')
      else
        @profiles = Profile.where('id != 1').order('name ASC')
      end     
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:user).permit!
    end
end