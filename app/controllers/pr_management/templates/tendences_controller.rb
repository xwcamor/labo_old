class PrManagement::Templates::TendencesController < ApplicationController
  before_action :authenticate_user
  
 

  # GET/POST /main_url/search
  def search
    index
    render :index
  end

  # GET /main_url 
  # GET /main_url.json 
  def index
    if User.authentication(session[:user_id],33)
      @lab_category_detail = LabCategoryDetail.find_by(id: params[:lab_category_detail_id])
      @lab_category_sub_detail = LabCategorySubDetail.where("lab_category_detail_id= ?", @lab_category_detail.id ).order("num_pos ASC").last

      #Tipo Patron Control
      @lab_sub_details1 = LabSubDetail.includes(:lab_detail=> [:lab] ).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = ? AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1", @lab_category_sub_detail.id, @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      #Tipo Muestras
      #@lab_sub_details2 = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = ? AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 2", @lab_category_sub_detail.id, @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      #Tipo Duplicado
      #@lab_sub_details3 = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = ? AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 3", @lab_category_sub_detail.id, @lab_category_detail.id ).order("labs.date_rehearsal ASC") 

      @lab_sub_detail_hid = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 61 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_oxi = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 62 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_nit = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 63 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_met = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 64 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_mon = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 65 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_dio = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 66 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_eti = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 67 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_eta = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 68 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
      @lab_sub_detail_ace = LabSubDetail.joins(:lab_detail=> [:lab]).where("labs.deleted=0 AND lab_details.deleted=0 AND lab_sub_details.deleted=0 AND lab_sub_details.lab_category_sub_detail_id = 69 AND labs.lab_category_detail_id = ? AND lab_details.lab_detail_type_id = 1",   @lab_category_detail.id ).order("labs.date_rehearsal ASC") 
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end
 
  
    
end