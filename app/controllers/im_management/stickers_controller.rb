class ImManagement::StickersController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_select, only: [:new, :edit]

  # GET/POST /url/search
  def search
    index
    render :index
  end

  # GET /url
  def index
    if user_permission.include?(65)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/1
  def show
    if user_permission.include?(65)
	  	@code = @main_model.code

	  	@qrcode = RQRCode::QRCode.new(@code)

	  	# Note: showing with default options specified explicitly
	  	@svg = @qrcode.as_svg(  color: '000', module_size: 1)

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /url/new
  def new
    if user_permission.include?(65)
      @num_tests = RemCorrelative.where("deleted=0").order("id DESC")
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if user_permission.include?(65)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /url
  def create
    @main_model = Sticker.new(model_params)
    if @main_model.save
      @main_model.generate_qr_link
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/stickers" # Prevent to use back to create
      redirect_to im_management_sticker_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to new_im_management_sticker_path 
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to "/im_management/stickers" # Prevent to use back to create
      redirect_to im_management_sticker_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to edit_im_management_sticker_path(@main_model) 
    end
  end
  
  # GET /url/1/delete
  def delete
    if user_permission.include?(65)
      redirect_on_back_to "/im_management/stickers" # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /url/1
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to im_management_stickers_path
  end

  # GET /url/1.json
  def data_json
    @list_array = Sticker.where("deleted=0")
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = Sticker.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @url_html = "/im_management/stickers/"
      @url_json = "/im_management/stickers/data_json.json"      
      @list_array = Sticker.where("deleted= 0") 
    end

    # Callback New Model.
    def set_model_new
      @main_model = Sticker.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = Sticker.find(params[:sticker_id])
    end

    # Callback for Select Options.
    def set_select
      #@countries = Country.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:sticker).permit!
    end
end