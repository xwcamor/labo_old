class PrManagement::Templates::LabsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy  ]
  before_action :set_model_validate, only: [:validate ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_column_names#, only: [:show ]
  before_action :set_url
  before_action :set_nested_url, only: [:show]
  before_action :set_array_nested, only: [:show ]
  before_action :set_select

  # GET/POST /url/search
  def search
    index
    render :index
  end

  # GET /url 
  def index
    if user_permission.include?(33)
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id])

      @state = params[:state]
      @date  = params[:date]

      if params[:state].present?
        if params[:state].to_i == 0
          @list_array = Lab.where("deleted=0 AND state=0 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")
          #@lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
          @lab_details = LabDetail.where("lab_id IN ( SELECT id FROM labs WHERE deleted=0 AND state=0 AND lab_category_detail_id = #{@lab_category_detail.id} ORDER BY date_rehearsal DESC )")
        else
          @list_array = Lab.where("deleted=0 AND state=1 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")          
          #@lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
          @lab_details = LabDetail.where("lab_id IN ( SELECT id FROM labs WHERE deleted=0 AND state=1 AND lab_category_detail_id = #{@lab_category_detail.id} ORDER BY date_rehearsal DESC )")
        end
      else
        if params[:date].present?
          @list_array = Lab.where("deleted=0 AND date_rehearsal = ? AND lab_category_detail_id = ?", params[:date],@lab_category_detail.id).order("date_rehearsal DESC")
          #@lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })          
          @lab_details = LabDetail.where("lab_id IN ( SELECT id FROM labs WHERE deleted=0 AND date_rehearsal= '#{@date}' AND lab_category_detail_id = #{@lab_category_detail.id} ORDER BY date_rehearsal DESC )")          
        else
          @list_array = Lab.where("deleted=0 AND lab_category_detail_id = ?",@lab_category_detail.id).order("date_rehearsal DESC")
          #@lab_details = LabDetail.where("lab_id IN (?)",@list_array.map { |e| e.id })
          @lab_details = LabDetail.includes(:lab_detail_type, :user, :lab_category_sub_details).where("lab_id IN ( SELECT id FROM labs WHERE deleted=0 AND lab_category_detail_id = #{@lab_category_detail.id} ORDER BY date_rehearsal DESC )")          
        end
      end      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/new
  def new
    if user_permission.include?(34)   
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1
  def show
    if user_permission.include?(35)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if user_permission.include?(36)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
  
  # GET /url/1/delete
  def delete
    if user_permission.include?(37)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /url/1/validate
  def validate
    if user_permission.include?(36)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end  
  end

  # POST /url
  def create
    @main_model = Lab.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to @main_url.to_s + "/" + @main_model.id.to_s
    else
      flash[:notice] = 'Registro duplicado (Fecha duplicada).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/new"
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to @main_url.to_s  
    else
      flash[:notice] = 'Registro duplicado (Fecha duplicada).'
      flash[:type_message] = 'danger'
      redirect_to @main_url.to_s + "/" + @main_model.id.to_s + "/edit"
    end
  end

  # DELETE /url/1
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to @main_url.to_s
  end



  private
    # Callback Display Data on Index View.
    def view_index_data
    end
      
    # Callback Main Model.
    def set_model
      @main_model = Lab.find(params[:id])
    end

    # Callback Main Model.
    def set_model_validate
      @main_model = Lab.find(params[:lab_id])
    end

    # Callback New Model.
    def set_model_new
      @main_model = Lab.new
    end
    
    # Callback List Array Nested
    def set_array_nested
      @main_model = Lab.find(params[:id])
      @lab_details = LabDetail.where("deleted=0 AND lab_id = ?",@main_model.id)
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = Lab.find(params[:lab_id])
    end

    # Callback For Select.
    def set_select   
      @lab_detail_types = LabDetailType.where("deleted=0")
    end
    
    # Callback Get URL.
    def set_url
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @main_url =   "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs"
      @admin_url =  "/pr_management/admin_templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs"
      @title = LabCategoryDetail.find(@lab_category_detail.id)
      @main_name = @title.name
      @secondary_name = @title.name
    end

    # Callback Get Nested URL.
    def set_nested_url
      @lab_category_detail = LabCategoryDetail.find(params[:lab_category_detail_id]) # Module ID
      @lab = Lab.find(params[:id]) # Lab ID
      @nested_url = "/pr_management/templates/lab_category_details/" + @lab_category_detail.id.to_s + "/labs/"+ @lab.id.to_s + "/lab_details"      
    end

    # Callback Get Column Names.
    def set_column_names #need change id
      @lab_category_sub_details = LabCategorySubDetail.where("deleted= 0 AND lab_category_detail_id = ?",params[:lab_category_detail_id]).order("num_pos ASC") 
    end
    
    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:lab).permit!
    end
end