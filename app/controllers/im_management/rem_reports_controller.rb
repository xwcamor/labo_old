class ImManagement::RemReportsController < ApplicationController
  before_action :authenticate_user
  before_action :view_index_data, only: [:index]
  before_action :set_model, only: [:show, :edit, :update, :destroy ]
  before_action :set_model_new, only: [:new]
  before_action :set_model_delete, only: [:delete,:validate,:customer_evidence]
  before_action :set_select, only: [:new,:edit ]

  # GET/POST /url/search
  def search
    index
    render :index
  end

  # GET /url
  def index
    if User.authentication(session[:user_id],42)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end
  end

  # GET /url/1
  def show
    if User.authentication(session[:user_id],42)

      respond_to do |format|
        format.html
        format.doc
        format.pdf  { 
          render :pdf => "#{@main_model.transformer.num_serie}-#{@main_model.rem_correlative.rem.num_os}",
            layout: "pdf",
            #viewport_size: '1280x1024',
            show_as_html:               params.key?('debug'), #  /file.pdf?debug
            margin:  {  top:     3,#20,    # default 10 (mm)
                        #left:   10,
                        #right:  10,
                        bottom:  30
            },
            #header: { html: { template: 'layouts/pdf_header'},
                        #center:        '12',
                        #font_name:     '8px',
            #            font_size:      12,
                        # left:         'TEXT',
                        # right:        'TEXT',
                        # spacing:       REAL,
                        # line:          true
            #},
            footer: { html: { template: 'layouts/pdf_footer'},
                            #center:            '12',
                            #font_name:         '8px',
                            font_size:         12,
                            # left:              'TEXT',
                            # right:             'TEXT',
                            # spacing:           REAL,
                            # line:              true
            },
            :orientation => 'Portrait',:page_size => 'A4'   
        }  



      end  
      
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end
  
  # GET /url/new
  def new
    if User.authentication(session[:user_id],42)
      @max_value = RemReport.where("deleted=0").maximum(:num_report_small).to_i + 1 
      @rem_correlative = RemCorrelative.find(params[:rem_correlative_id])    
      @last_num_year = RemReport.where("deleted=0").last
      #@rem_jobs = RemJob.where("deleted=0 AND state=1 AND rem_correlative_id = ?",@rem_correlative.id)    
      @rem_jobs = RemJob.where("deleted=0 AND task_done=1 AND state=1 AND rem_correlative_id = ?",params[:rem_correlative_id] )  
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end      
  end

  # GET /url/1/edit
  def edit
    if User.authentication(session[:user_id],42)
      #@rem_jobs = RemJob.where("deleted=0 AND state=1 AND rem_correlative_id = ?",@rem_correlative.id)     
      @rem_jobs = RemJob.where("deleted=0 AND task_done=1 AND state=1 AND rem_correlative_id = ?",@main_model.rem_correlative_id )  
      
      @transformer_makers = Mark.where(deleted: 0).order("name ASC")
      @transformer_types = TransformerType.where(deleted: 0).order("name ASC")
      @transformer_expansions = TransformerPreservation.where(deleted: 0).order("name ASC")
      @transformer_points = TransformerPoint.where(deleted: 0).order("name ASC")
      @transformer_switches = ConmutationType.where(deleted: 0).order("name ASC")
      @transformer_oil_types = OilType.where(deleted: 0).order("name ASC")
      @transformer_oil_marks = TransformerOilMark.where(deleted: 0).order("name ASC")
      @transformer_oil_units = TransformerOilUnit.where(deleted: 0).order("name ASC")   
      redirect_on_back_to im_management_rem_show_reports_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create   

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # POST /url
  def create
    @main_model = RemReport.new(model_params)
    if @main_model.save
      #flash[:notice] = 'Registro creado.'
      #flash[:type_message] = 'success'
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
      #redirect_to im_management_rem_update_data_path(@main_model.rem_correlative.rem_id)
      redirect_to im_management_rem_report_load_add_details_path(@main_model.id)
    else
      flash[:notice] = 'Registro duplicado (Número).'
      flash[:type_message] = 'danger'
      redirect_to im_management_rem_path(@main_model.rem_correlative.rem_id)
    end 
  end

  # PATCH/PUT /url/1
  def update
    if @main_model.update(model_params)
      flash[:notice] = 'Registro actualizado.'
      flash[:type_message] = 'success'
      redirect_on_back_to im_management_rem_show_reports_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
      redirect_to im_management_rem_report_load_add_details_path(@main_model.id)
    else#/im_management/rem_reports/719/add_details
      flash[:notice] = 'Registro duplicado (Nombre).'
      flash[:type_message] = 'danger'
      redirect_to im_management_rem_path(@main_model.rem_correlative.rem_id)
    end
  end

  # GET /url/1  custom action for update (route is on post)
  def update_data
    @main_model = RemReport.find(params[:rem_report_id])
    if @main_model.update(model_params)
      flash[:notice] = 'Se actualizaron los datos correctamente.'
      flash[:type_message] = 'success'
      redirect_on_back_to im_management_rem_show_reports_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
      redirect_to im_management_rem_report_add_details_path(@main_model.id)
    end    
  end
  
  # GET /url/1/delete
  def delete
    if User.authentication(session[:user_id],42)
      redirect_on_back_to im_management_rem_show_reports_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/delete
  def validate
    if User.authentication(session[:user_id],42)
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end


  # GET /url/1/add_details
  def load_add_details
    if User.authentication(session[:user_id],42)
      @main_model = RemReport.find(params[:rem_report_id])
      @norms = Norm.where("deleted=0")
      @rem_signatures = RemSignature.where("deleted=0")
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/add_details
  def add_details
    if User.authentication(session[:user_id],42)
      @main_model = RemReport.find(params[:rem_report_id])
      @norms = Norm.where("deleted=0")
      @rem_signatures = RemSignature.where("deleted=0")
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create

    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end
 
  # GET /url/1/add_details
  def add_details_autodiagnostic
    if User.authentication(session[:user_id],42)
      @main_model = RemReport.find(params[:rem_report_id])
      @norms = Norm.where("deleted=0")
      @rem_signatures = RemSignature.where("deleted=0")
      @main_model.autodetect_tests_active
      
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
      redirect_to im_management_rem_report_add_details_path(@main_model.id)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

   # GET /url/1/add_signatures
  def add_signatures
    if User.authentication(session[:user_id],42)
      @main_model = RemReport.find(params[:rem_report_id])
      @rem_signatures = RemSignature.where("deleted=0")
      redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end

  # GET /url/1/customer_evidence
  def customer_evidence
    if User.authentication(session[:user_id],42)
       @main_model = RemReport.find(params[:rem_report_id])
       redirect_on_back_to im_management_rem_path(@main_model.rem_correlative.rem_id) # Prevent to use back to create
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end         
  end


  # DELETE /url/1
  def destroy
    if User.authentication(session[:user_id],45)
      @main_model.update_attribute(:deleted,1)
      flash[:notice] = 'Registro eliminado.'
      flash[:type_message] = 'danger'    
      #redirect_to im_management_rem_update_data_path(@main_model.rem_correlative.rem_id)
      redirect_to im_management_rem_show_reports_path(@main_model.rem_correlative.rem_id)
    else
      flash[:notice] = "No tienes acceso."
      flash[:type_message] = 'danger'
      redirect_to [:user_management,:authentications]
    end    
  end

  private
    # Callback Main Model.
    def set_model
      @main_model = RemReport.find(params[:id])
    end
      
    # Callback Display Data on Index View.
    def view_index_data
      @rcorrelatives = RemCorrelative.joins(:rem).where("rems.deleted=0 AND rem_correlatives.deleted=0")
      @list_array = RemReport.where("deleted =0  AND rem_correlative_id IN (?)",@rcorrelatives.map { |e| e.id })
    end

    # Callback New Model.
    def set_model_new
      @main_model = RemReport.new
    end

    # Callback Get Param Id for Delete Method.
    def set_model_delete    
      @main_model = RemReport.find(params[:rem_report_id])
    end

    # Callback for Select Options.
    def set_select
      if params[:rem_correlative_id].present?
        @rem_correlative = RemCorrelative.find(params[:rem_correlative_id])
      else
        @rem_correlative = RemCorrelative.find(@main_model.rem_correlative_id)
      end
      @samplers = Sampler.where(deleted: 0).order("name ASC")
      @rem_report_reasons = RemReportReason.where(deleted: 0).order("name ASC")
      
      #@tr_rim_details = RimDetail.where("deleted=0 AND rim_id = ?",@rim.id)
      #@transformers = Transformer.where("deleted=0 AND customer_id = ?",@rim.customer_id)
      @transformers = Transformer.where("id = ?", params[:transformer_id]  )

      @transformer_makers = Mark.where(deleted: 0).order("name ASC")
      @transformer_types = TransformerType.where(deleted: 0).order("name ASC")
      @transformer_expansions = TransformerPreservation.where(deleted: 0).order("name ASC")
      @transformer_points = TransformerPoint.where(deleted: 0).order("name ASC")
      @transformer_switches = ConmutationType.where(deleted: 0).order("name ASC")
      @transformer_oil_types = OilType.where(deleted: 0).order("name ASC")
      @transformer_oil_marks = TransformerOilMark.where(deleted: 0).order("name ASC")
      @transformer_oil_units = TransformerOilUnit.where(deleted: 0).order("name ASC")

      
    end  

    # Never trust parameters from the scary internet, only allow the white list through.
    def model_params
       params.require(:rem_report).permit!
    end
end