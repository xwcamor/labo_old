json.array! @list_array do |array|
  json.id             array.id 
  json.country_name   array.country.try(:name) rescue ""
  json.num_doc        array.num_doc 
  json.name           array.name.upcase rescue "-"
  json.address        array.address 
  json.contact_info   array.contact_info 
 
 
  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
end  