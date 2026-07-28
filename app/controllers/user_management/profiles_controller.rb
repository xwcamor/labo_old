class UserManagement::ProfilesController < ApplicationController
  before_action :authenticate_user

  # GET /user_management/profiles
  def index
    if User.authentication(session[:user_id],9)
      @list_profiles = Profile.all
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
  
  # GET /user_management/profiles/new
  def new
    if User.authentication(session[:user_id],10)
      @profile = Profile.new
      @accesses = Access.where("id NOT IN (14,15,16,17,18,19,20,21,22) AND parent_id= 0").order('name ASC').map do |access|
        { parent: access, children: Access.where(parent_id: access.id).order('name ASC') }         
      end
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # POST /user_management/profiles
  # POST /user_management/profiles.json
  def create
    @profile = Profile.new(profile_params)
    @accesses = Access.all

    if @profile.save
      @accesses.each do |access|
        if params["access_"+access.id.to_s] == "on"
          profile_access = ProfileAccess.new()
          profile_access.access_id = access.id
          profile_access.profile_id = @profile.id
          profile_access.save
        end
      end
        
      @condition= ProfileAccess.where(profile_id: @profile.id).count
      if @condition.to_i == 0
        @profile.destroy
        flash[:notice] = 'Por favor seleccion al menos 1.'
        flash[:type_message] = 'danger'
        redirect_to [:new_user_management,:profile]
      else
        flash[:notice] = 'Data creada.'
        flash[:type_message] = 'success'
        redirect_to [:user_management, @profile]
      end
    else
      flash[:notice] = 'Eror al crear.'
      flash[:type_message] = 'danger'
      redirect_to [:new_user_management,:profile]
    end
  end

  # GET /user_management/profiles/1
  def show
    if User.authentication(session[:user_id],11)
      @profile = Profile.find params[:id]

      @profile_access= ProfileAccess.where(profile_id: @profile.id).joins(:access).order("accesses.name")
      @accesses = Access.where("parent_id= 0 AND id IN (?)",@profile_access.map { |e| e.access_id }).order('name ASC').map do |access|
        { parent: access, children: Access.where(parent_id: access.id).order('name ASC') }         
      end
      #CHECKED
      @px_access= ProfileAccess.where(profile_id: @profile.id).joins(:access)
      @access = Access.where('id IN (?)',@px_access.map { |e| e.access_id })
 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /user_management/profiles/1/edit
  def edit

    if User.authentication(session[:user_id],12)

      @profile = Profile.find(params[:id])
      #ARRAY
      @profile_access = ProfileAccess.where('profile_id = ?',@profile.id)
      if current_user.id == 1
        @accesses = Access.where("parent_id= 0").order('name ASC').map do |access|
          { parent: access, children: Access.where(parent_id: access.id).order('name ASC') }         
        end      
      else  
        @accesses = Access.where("id NOT IN (14,15,16,17,18,19,20,21,22) AND parent_id= 0").order('name ASC').map do |access|
          { parent: access, children: Access.where(parent_id: access.id).order('name ASC') }         
        end
      end
      #CHECKED
      @px_access= ProfileAccess.where(profile_id: @profile.id).joins(:access)
      @access = Access.where('id IN (?)',@px_access.map { |e| e.access_id })
 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end

  end

  # PUT /user_management/profiles
  def update

    @profile = Profile.find(params[:id])
    @accesses = Access.all
    
    if @profile.update(profile_params)
      
      @profile.profile_accesses.each do |pa|
        pa.destroy
      end 
 
      @accesses.each do |access|
        if params["access_"+access.id.to_s] == "on"
          profile_access = ProfileAccess.new()
          profile_access.access_id = access.id
          profile_access.profile_id = @profile.id
          profile_access.save
        end
      end

      @condition= ProfileAccess.where(profile_id: @profile.id).count
      if @condition.to_i == 0
        @profile.destroy
        flash[:notice] = 'Selecciona al menos 1.'
        flash[:type_message] = 'danger'
        redirect_to [:edit_user_management,:profile]
      else
        flash[:notice] = 'Data actualizada.'
        flash[:type_message] = 'success'
        redirect_to [:user_management, @profile]
      end

    else
      flash[:notice] = 'Error al actualizar.'
      flash[:type_message] = 'danger'
      render :edit
    end

  end

################################################ 

  def destroy

    if User.authentication(session[:user_id],13)

      @profile = Profile.find(params[:id])

      @profile_accesses = ProfileAccess.where(profile_id: params[:id])
      @profile_accesses.each do |profile_access|
        profile_access.destroy
      end
      @profile.destroy      

      flash[:notice] = 'Data eliminada.'
      flash[:type_message] = 'success'
      redirect_to [:user_management,:profiles]

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end

  end

###############################################

  private
    def profile_params
       params.require(:profile).permit!
    end

################################################

end
