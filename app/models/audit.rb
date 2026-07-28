class Audit < ApplicationRecord
  # Model relationships
  belongs_to :user
 
  serialize :audited_changes

  # Actions using private
  #before_save :save_default_values, :if => :new_record?

  # Validate
  #validates_uniqueness_of :name, conditions: -> { where(deleted: '0') }, :case_sensitive => false,:message => "El registro se encuentra en uso."
 
  # Method string on action show
  def str_created_at
    self.created_at.strftime("%d-%m-%Y %H:%M:%S")
  end

  # Method string on action show
  def str_created_at_table
    self.created_at.strftime("%Y%m%d")
  end

  # Method string on action show
  def str_action
    @deleted ='{"deleted"=>[0, 1]}'
    if  self.audited_changes.to_s == @deleted
     return "Eliminó Data"
    else
      if  self.action == "update"
        return "Actualizó Data" 
      else
        return "Creó Data"
      end
    end
  end

  # Method string on action show
  def str_auditable_type
    return "Perfiles"        if auditable_type == "Profile"    
    return "Usuarios"        if auditable_type == "User"    
    return "Clientes"        if auditable_type == "Customer"
    return "Paises"          if auditable_type == "Country"
    return "Muestreador"     if auditable_type == "Sampler"

    return "Conmutadores"    if auditable_type == "ConmutationType"
    return "Tipo de Aceite"  if auditable_type == "OilType"
    return "Marcas"          if auditable_type == "Mark"
    return "Transformador"   if auditable_type == "Transformer"
    return "Marca de aceite" if auditable_type == "TransformerOilMark"
    return "Tipos de Equipo" if auditable_type == "TransformerType"
    return "Sistema de Expansion" if auditable_type == "TransformerPreservation"
    return "U.Medida de Aceite"   if auditable_type == "TransformerOilUnit"
    return "Punto de Muestreo"    if auditable_type == "TransformerPoint"


    return "PR - Ajustes - Categorías"          if auditable_type == "LabCategoryDetailType"
    return "PR - Ajustes - Módulos"             if auditable_type == "LabCategoryDetail"
    return "PR - Ajustes - Columna del Módulo"  if auditable_type == "LabCategorySubDetail"
    return "PR - Ajustes - Opciones de Columna" if auditable_type == "LabCategorySubDetailOption"
    return "PR - Ajustes - Tipos de Columna"    if auditable_type == "LabCategorySubDetailType"            
    return "Registro Principal"                 if auditable_type == "Lab"
    return "Muestras"                           if auditable_type == "LabDetail"

    return "Ingreso de Muestra"                 if auditable_type == "Rem"
    return "Correlativo"                        if auditable_type == "RemCorrelative"    
    return "Reporte de Correlativo"             if auditable_type == "RemReport"
    return "Reporte- Motivos"                   if auditable_type == "RemReportReason"
    return "Firmas"                             if auditable_type == "RemSignature"
    return "Firma de Personal de Laboratorio"   if auditable_type == "RemUserSignature"

    return "Stock"                             if auditable_type == "Stock"
    return "Seguimiento de Stock"              if auditable_type == "StockDetail"


    return "Temperatura- Croma"              if auditable_type == "CroTemperature"
    return "Temperatura- Fiqui"              if auditable_type == "FiqTemperature"



    return "TRAPP - Transformador"             if auditable_type == "TransformerTrapp"
    return "TRAPP - Cromatografías"            if auditable_type == "ChromatographicalTrapp"
    return "TRAPP - Fiquis"                    if auditable_type == "PhysicalTrapp"
    return "TRAPP - Furanos"                   if auditable_type == "FuranoTrapp"
    

  end  

  # Method string on action show
  def str_auditable_type_details
    if auditable_type == "User"
      user = User.find(self.auditable_id)
      return "Usuario: " + user.str_complete_name    

    elsif auditable_type == "Stock"
      stock = Stock.find(self.auditable_id) rescue ""
      return "Stock: " + stock.name rescue ""

    elsif auditable_type == "StockDetail"
      stock_detail = StockDetail.find(self.auditable_id) rescue ""
      return "Seguimiento de Stock: " + stock_detail.str_date_loan rescue ""


    elsif auditable_type == "Customer"
      customer = Customer.find(self.auditable_id) rescue ""
      return "Cliente: " + customer.name rescue ""

    elsif auditable_type == "Country"
      country = Country.find(self.auditable_id)rescue ""
      return "Pais: " + country.name rescue ""

    elsif auditable_type == "ConmutationType"
      conmutation_type = ConmutationType.find(self.auditable_id)
      return "Conmutador: " + conmutation_type.name

    elsif auditable_type == "OilType"
      oil_type = OilType.find(self.auditable_id) rescue ""
      return "Tipo de Aceite: " + oil_type.name rescue ""

    elsif auditable_type == "Mark"
      mark = Mark.find(self.auditable_id)rescue ""
      return "Marca: " + mark.name rescue ""

    elsif auditable_type == "Sampler"
      sampler = Sampler.find(self.auditable_id)
      return "Muestreador: " + sampler.name

    elsif auditable_type == "TransformerOilMark"
      transformer_oil_mark = TransformerOilMark.find(self.auditable_id)
      return "Marca de Aceite: " + transformer_oil_mark.name

    elsif auditable_type == "Transformer"
      transformer = Transformer.find(self.auditable_id)
      return "Transformador: " + transformer.num_serie

    elsif auditable_type == "TransformerType"
      transformer_type = TransformerType.find(self.auditable_id)
      return "Tipo de Equipo: " + transformer_type.name
     
    elsif auditable_type == "TransformerPreservation"
      transformer_preservation = TransformerPreservation.find(self.auditable_id)
      return "Sistema de Expansion: " + transformer_preservation.name

    elsif auditable_type == "TransformerOilUnit"
      transformer_oil_unit = TransformerOilUnit.find(self.auditable_id)
      return "U. Medida de Aceite: " + transformer_oil_unit.name

    elsif auditable_type == "TransformerPoint"
      transformer_point = TransformerPoint.find(self.auditable_id)
      return "Punto de Muestreo " + transformer_point.name

    elsif auditable_type == "Rem"
      rem = Rem.find(self.auditable_id)
      return "Ingreso de Muestra: " + rem.str_date_received

    elsif auditable_type == "RemCorrelative"
      rem_correlative = RemCorrelative.find(self.auditable_id)
      return "Correlativo: " + rem_correlative.str_correlative_number

    elsif auditable_type == "RemReport"
      rem_report = RemReport.find(self.auditable_id)
      return "Reporte de Correlativo: " + rem_report.num_report

    elsif auditable_type == "RemReportReason"
      rem_report_reason = RemReportReason.find(self.auditable_id)
      return "Reporte - Motivo: " + rem_report_reason.name      
  
    elsif auditable_type == "RemSignature"
      rem_signature = RemSignature.find(self.auditable_id)
      return "Firma: " + rem_signature.name  

    elsif auditable_type == "RemUserSignature"
      rem_user_signature = RemUserSignature.find(self.auditable_id)
      return "Firmas de Personal de Lab: " + rem_user_signature.name  

    elsif auditable_type == "LabCategoryDetailType"
      lab_cat_det_typ = LabCategoryDetailType.find(self.auditable_id)
      return  lab_cat_det_typ.name

    elsif auditable_type == "LabCategoryDetail"
      lab_cat_det = LabCategoryDetail.find(self.auditable_id)
      return  lab_cat_det.name

    elsif auditable_type == "LabCategorySubDetail"
      lab_cat_sdet = LabCategorySubDetail.find(self.auditable_id)
      return  lab_cat_sdet.name          

    elsif auditable_type == "LabCategorySubDetailType"
      lab_cat_sdet_typ = LabCategorySubDetailType.find(self.auditable_id)
      return  lab_cat_sdet_typ.name      

    elsif auditable_type == "Lab"
      lab = Lab.find(self.auditable_id)
      return  lab.lab_category_detail.name   

    elsif auditable_type == "LabDetail"
      lab_detail = LabDetail.find(self.auditable_id)
      return lab_detail.lab.lab_category_detail.name + " ( " + lab_detail.lab.str_date_rehearsal.to_s + " <a href='https://lab.hitachipgtr.com/pr_management/templates/lab_category_details/" +  lab_detail.lab.lab_category_detail_id.to_s + "/labs/" + lab_detail.lab_id.to_s + "/lab_details/" + lab_detail.id.to_s + "/edit'>url</a> )"

    elsif auditable_type == "TransformerTrapp"
      transformer_trapp = TransformerTrapp.find(self.auditable_id)
      return  transformer_trapp.num_serie

    elsif auditable_type == "ChromatographicalTrapp"
      chromatographical_trapp = ChromatographicalTrapp.find(self.auditable_id)
      return  chromatographical_trapp.str_date_rehearsal rescue ""

    elsif auditable_type == "PhysicalTrapp"
      physical_trapp = PhysicalTrapp.find(self.auditable_id)
      return  physical_trapp.str_date_rehearsal rescue ""

    elsif auditable_type == "FuranoTrapp"
      furano_trapp = FuranoTrapp.find(self.auditable_id)
      return  furano_trapp.str_date_rehearsal rescue ""


    end  
  end  

  # Pagination = 10
  self.per_page = 10

  private
    def save_default_values
      self.deleted = 0    
    end 
end 