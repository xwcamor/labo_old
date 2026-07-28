class ApplicationController < ActionController::Base
  before_action :set_permission 

  #helper :all
  helper_method :current_user
  helper_method :user_permission
  helper_method :amchart_license
  helper_method :main_notifications
  helper_method :count_unconfirmed_m1
  helper_method :lab_category_detail_types
  before_action :count_days_in_red

  
  protect_from_forgery
  #protect_from_forgery with: :exception


  def current_user
    # Note: we want to use "find_by_id" because it's OK to return a nil.
    # If we were to use User.find, it would throw an exception if the user can't be found.
    @current_user ||= User.find_by_id(session[:user_id]) if session[:user_id]
    @current_user ||= User.find_by_authentication_token(cookies[:auth_token]) if cookies[:auth_token] && @current_user.nil?
    @current_user
  end

  def main_notifications
    @main_notifications =  UserNotification.where(deleted: 0,state: 0,user_id:session[:user_id] ).includes(:user,:transformer)
  end

  
  
  # truco para guardar la IP
  def record_activity(note)
      @activity = ActivityLog.new
      @activity.user_id = current_user.id
      @activity.note = note
      @activity.browser = request.env['HTTP_USER_AGENT']
      @activity.ip_address = request.env['REMOTE_ADDR']
      @activity.controller = controller_name 
      @activity.action = action_name 
      @activity.params = params.inspect.to_s
      @activity.save
  end

  # Count no validated data
  def count_unconfirmed_m1
    #m1_unconfirmed = MLab.where("deleted= 0 AND state =1 AND m_title_id = 1")
    #return m1_unconfirmed.size
  end  
  
  def lab_category_detail_types
    @lab_category_detail_types = LabCategoryDetailType.where("deleted=0")
    return @lab_category_detail_types
  end

  def user_permission
    profile = Profile.select("profile_accesses.access_id").joins(:profile_accesses).where("profiles.id= ?", current_user.profile_id )
   # puts "Mostrando todos los accesos del perfil que usa el usuario....."
    return profile.map { |e| e.access_id }
  end

#################################################
  private
 
  def authorize
    unless User.find_by_id(session[:user_id])
      session[:original_uri] = request.url
      flash[:notice] = "Please login2"
      redirect_to :root
    end
  end

  def authenticate_user
    if current_user.nil?
      flash[:error] = 'Por favor logeate.'
      redirect_to :root
    end
  end

 
  def get_extension(file)
    begin
      file_name = file['datafile'].original_filename
      parse_val = file_name.split(".")
      extension = parse_val[parse_val.length-1].downcase
    rescue
      extension = ""
    end
    return extension
  end

 # Errores
  def get_errors(object)
    str_error = ""
    object.errors.each do |attr, message|
      str_error = str_error + message + "<br/>"
    end
    return str_error
  end

  # AMCHART LICENSE
  def amchart_license
    @amchart_license = Rails.application.credentials.licences[:amchart]
    return @amchart_license
  end

  # CREATE VALUE TO USE ON VIEWS
  def set_permission
    if current_user.present?
      @user_permission = user_permission
     # puts "Generando variable global de permisos para ser usado en las vistas....."
    end
  end

  def count_days_in_red
    @days_in_red_count = Rem.where("deleted = 0 AND state = 0").select { |rem| rem.days_remaining.present? && rem.days_remaining <= 2 }.count

  end



end
