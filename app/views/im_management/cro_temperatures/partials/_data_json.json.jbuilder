json.array! @list_array do |array|
  json.id     array.id 
  json.date_temperature   array.str_date_temperature rescue "-"
  json.cro_lab_pre        array.cro_lab_pre rescue "-"
  json.cro_lab_tem        array.cro_lab_tem rescue "-"
  json.cro_lab_hum        array.cro_lab_hum rescue "-"
 
  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
end  