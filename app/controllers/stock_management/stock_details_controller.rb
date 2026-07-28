class StockManagement::StockDetailsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete]
  before_action :set_select, only: [:new, :edit]

  # GET/POST /supervisors/search
  def search
    index
    render :index
  end

  # GET /supervisors
  # GET /supervisors.json 
  def index
    if user_permission.include?(58)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /supervisors/1
  # GET /supervisors/1.json
  def show
    if user_permission.include?(58)
      @stocks= Stock.where("deleted=0")
      @nested = @main_model.stock_detail_moves.build
      @stock_detail_moves = StockDetailMove.where("deleted=0 AND stock_detail_id = ?",params[:id])
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /supervisors/new
  def new
    if user_permission.include?(58)
      
      @nested = @main_model.stock_detail_moves.build
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /supervisors/1/edit
  def edit
    if user_permission.include?(58)

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /supervisors
  # POST /supervisors.json
  def create
    @main_model = StockDetail.new(model_params)
    if @main_model.save
      flash[:notice] = 'Registro creado.'
      flash[:type_message] = 'success'
      redirect_to stock_management_stock_details_path
    else
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to new_stock_management_stock_detail_path 
    end 
  end

  # PATCH/PUT /supervisors/1
  # PATCH/PUT /supervisors/1.json
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_to stock_management_stock_detail_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado (Nº Documento).'
      flash[:type_message] = 'danger'
      redirect_to edit_stock_management_stock_detail_path(@main_model) 
    end
  end
  
  # GET /supervisors/1/delete
  def delete
    if user_permission.include?(58)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # DELETE /supervisors/1
  # DELETE /supervisors/1.json  
  def destroy
    @main_model.update_attribute(:deleted,1)
    flash[:notice] = 'Registro eliminado.'
    flash[:type_message] = 'danger'    
    redirect_to stock_management_stock_details_path
  end

  # GET /supervisors/1/delete
  def historical
    if user_permission.include?(58)
      @stocks= Stock.where("deleted=0")
      @main_model = StockDetail.find(params[:stock_detail_id])
      @stock_detail_moves = StockDetailMove.where("deleted=0 AND stock_detail_id = ?",params[:stock_detail_id])      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end


  private
    # Callback Main Model.
    def set_model
      @main_model = StockDetail.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @list_array = StockDetail.includes(stock_detail_moves: [:stock,:stock_detail_returns]).where("deleted= 0") 
    end

    # Callback New Model.
    def set_model_new
      @main_model = StockDetail.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = StockDetail.find(params[:stock_detail_id])
    end

    # Callback for Select Options.
    def set_select
      @stocks = Stock.where(deleted: 0).order("name ASC")
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:stock_detail).permit!
    end
end