PASOS PARA AGREGAR TAREAS EN INGRESO DE MUESTRAS
___________________________________________


PASO 1:
AGREGAR COMPLETAR EL NUEVO MODULO CON SUS COLUMNAS 
OJO: LA ULTIMA COLUMNA ES EL RESULTADO FINAL



PASO 2
Agregar el boton para que salga la prueba
/apphitachi/app/views/im_management/rem_reports/partials/form_edit_data_tests.html.erb
/apphitachi/app/views/im_management/rem_reports/partials/form_new_data_tests.html.erb

gregar los modulos
<% if rem_job.lab_category_detail_id == 29 %>
  <input name="rem_report[rem_report_details_attributes][0][r100_display]" type="checkbox" class="form-check-input" value="1" checked="true" >  
  <input name="rem_report[rem_report_details_attributes][0][r100_lab_detail_id]" type="hidden" value="<%= rem_job.lab_detail_id %>">
<% end %>     


Paso 3
report_physicals.erb en caso de FQ

Paso 4
Agregar la prueba para que aparezca en el formulario
/apphitachi/app/views/im_management/rem_reports/partials/form_add_details.html.erb
 @rem_report_detail.r100_display.to_i  == 1

 Paso 5
 Agregar el campo al reporte
 /apphitachi/app/views/im_management/rem_reports/show.erb

 @rem_report_detail.r100_display.to_i  == 1 %>   