json.array! @list_array do |array|
  json.id                              array.id 
  json.customer_name                   array.customer.try(:name) rescue "" 
  json.num_serie                       array.num_serie 
  json.location                        array.location 
  json.mark_name                       array.mark.try(:name) rescue ""
  json.num_ten                         array.num_ten 
  json.num_pot                         array.num_pot 
  json.transformer_type_name           array.transformer_type.try(:name) rescue ""
  json.oil_type_name                   array.oil_type.try(:name) rescue ""
  json.transformer_oil_mark_name       array.transformer_oil_mark.try(:name) rescue ""
  json.age                             array.age 
  json.conmutation_type_name           array.conmutation_type.try(:name) rescue ""
  json.transformer_preservation_name   array.transformer_preservation.try(:name) rescue ""      
 
  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
end  