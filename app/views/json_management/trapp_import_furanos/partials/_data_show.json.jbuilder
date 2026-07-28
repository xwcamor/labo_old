json.array! @list_array do |array|
  date_furano = FuranoTrapp.select("tr_app_development.transformers.num_serie , tr_app_development.furanos.date_rehearsal").joins("INNER JOIN tr_app_development.transformers ON tr_app_development.transformers.id = tr_app_development.furanos.transformer_id").where("tr_app_development.transformers.deleted = 0 AND tr_app_development.furanos.deleted = 0 AND tr_app_development.transformers.num_serie = ? AND tr_app_development.furanos.date_rehearsal = ?", array.transformer.num_serie, array.date_mue)
  #json.exist_furano     = date_furano.size
  
  if date_furano.size == 0
    json.id                 array.id
    json.transformer_id     array.transformer_id rescue "-"
    json.customer_id        array.transformer.customer_id rescue "-"
    json.customer_name      array.transformer.customer.name rescue "-"
    json.transformer_type   array.transformer.transformer_type.str_transformer_type_trapp rescue "-"
    json.num_serie          array.transformer.num_serie rescue "-"  
    json.date_mue           array.str_date_mue rescue "-" rescue "-"  
    json.fur_val            array.rem_report_details.first.fur_val rescue "-"  
    json.fur2_val           array.rem_report_details.first.fur2_val rescue "-"  
    json.fur3_val           array.rem_report_details.first.fur3_val rescue "-"  
    json.fur4_val           array.rem_report_details.first.fur4_val rescue "-"  
    json.fur5_val           array.rem_report_details.first.fur5_val rescue "-"  
    json.fur6_val           array.rem_report_details.first.fur6_val rescue "-"  
   
  end
 
end  