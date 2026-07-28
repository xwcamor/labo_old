json.array! @list_array do |array|
  date_croma = ChromatographicalTrapp.select("tr_app_development.transformers.num_serie , tr_app_development.chromatographicals.date_rehearsal").joins("INNER JOIN tr_app_development.transformers ON tr_app_development.transformers.id = tr_app_development.chromatographicals.transformer_id").where("tr_app_development.transformers.deleted = 0 AND tr_app_development.chromatographicals.deleted =0 AND tr_app_development.transformers.num_serie = ? AND tr_app_development.chromatographicals.date_rehearsal = ?", array.transformer.num_serie, array.date_mue)
  #json.exist_croma       = date_croma.size
  
  if date_croma.size == 0
    json.id                 array.id
    json.transformer_id     array.transformer_id rescue "-"
    json.customer_id        array.transformer.customer_id rescue "-"
    json.customer_name      array.transformer.customer.name rescue "-"
    json.transformer_type   array.transformer.transformer_type.str_transformer_type_trapp rescue "-"
    json.num_serie          array.transformer.num_serie rescue "-"  
    json.num_tag            array.transformer.num_tag rescue "-"  
    json.date_mue           array.str_date_mue rescue "-" rescue "-"  
    json.hid                array.rem_report_details.first.cro_val rescue "-"  
    json.oxi                array.rem_report_details.first.cro2_val rescue "-" 
    json.nit                array.rem_report_details.first.cro3_val rescue "-"  
    json.met                array.rem_report_details.first.cro4_val rescue "-"  
    json.mon                array.rem_report_details.first.cro5_val rescue "-"  
    json.dio                array.rem_report_details.first.cro6_val rescue "-"  
    json.eti                array.rem_report_details.first.cro7_val rescue "-"  
    json.eta                array.rem_report_details.first.cro8_val rescue "-"  
    json.ace                array.rem_report_details.first.cro9_val rescue "-"  
  end
 
  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
end  