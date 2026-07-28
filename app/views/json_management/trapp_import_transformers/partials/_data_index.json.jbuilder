json.array! @list_array do |array|
  json.id                 array.id
  json.customer_name      array.customer.try(:name)  rescue "-" 
  json.num_serie          array.num_serie
  json.num_tag            array.num_tag
  json.substation         array.location.upcase 
  json.num_vol            array.num_ten.split('/').map(&:to_f).max
  json.num_pot            array.num_pot.split('/').map(&:to_f).max
  json.age                array.age
  json.mark               array.mark.try(:name) rescue "-" 
  json.transformer_type   array.transformer_type.str_transformer_type_trapp rescue "-"
  json.oil_type           array.oil_type.try(:name) rescue "-"            
  json.conmutation_type   array.conmutation_type.name rescue "-" 
  json.preservation_type  array.transformer_preservation.str_name_trapp rescue "-".name rescue "-" 

  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
 

end  


