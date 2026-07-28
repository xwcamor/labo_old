json.array! @list_array do |array|
  date_physical = PhysicalTrapp.select("tr_app_development.transformers.num_serie , tr_app_development.physicals.date_rehearsal").joins("INNER JOIN tr_app_development.transformers ON tr_app_development.transformers.id = tr_app_development.physicals.transformer_id").where("tr_app_development.transformers.deleted = 0 AND tr_app_development.physicals.deleted = 0 AND tr_app_development.transformers.num_serie = ? AND tr_app_development.physicals.date_rehearsal = ?", array.transformer.num_serie, array.date_mue)
  #json.exist_physical      = date_physical.size
  
  if date_physical.size == 0
    json.exist_physical      = date_physical.size
    json.id                 array.id
    json.transformer_id     array.transformer_id rescue "-"
    json.customer_id        array.transformer.customer_id rescue "-"
    json.customer_name      array.transformer.customer.name rescue "-"
    json.transformer_type   array.transformer.transformer_type.str_transformer_type_trapp rescue "-"
    json.num_serie          array.transformer.num_serie rescue "-"  
    json.date_mue           array.str_date_mue rescue "-" rescue "-"  
    json.aci_val            array.rem_report_details.first.aci_val rescue "-"  
    json.f25_val            array.rem_report_details.first.f25_val rescue "-"  
    json.f100_val           array.rem_report_details.first.f100_val rescue "-"  
    json.rig_val            array.rem_report_details.first.rig_val rescue "-"  
    json.rigep_val          array.rem_report_details.first.rigep_val rescue "-"  
    json.ten_val            array.rem_report_details.first.ten_val rescue "-"  
    json.agu_val            array.rem_report_details.first.agu_val rescue "-"     
  end
 
end  