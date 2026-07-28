json.array! @list_array do |array|
  json.id     array.id 
  json.name   array.name rescue "-"
 
  #json.buttons_on  '<a href="' + supervisor_path(supervisor) + '" class="btn btn-success text-white" type="button" title="Ver" ><i class="fa fa-eye"></i> </a> '
  #json.buttons_off ''
end  