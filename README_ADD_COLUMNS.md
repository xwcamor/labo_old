PASO 1:

AGREGAR LA NUEVA COLUMNA EN EL MODULO 


PASO 2
ORDENAR LAS POSICIONES DE LAS COLUMNAS
OJO: LA COLUMNA RESULTADO SIEMPRE ES LA ULTIMA


PASO 3:
Crear un evento create temporalmente   
"""apphitachi/app/views/pr_management/templates/labs/partials/table.html.erb""""

EJM:
<%= lab_detail.id %>
<% LabSubDetail.create(:lab_detail_id => lab_detail.id,:lab_category_sub_detail_id => xxxxxxxx,:name=>"" )%>


191 y 192 son los id de las nuevas columnas creadas

<%= lab_detail.id %>
<% LabSubDetail.create(:lab_detail_id => lab_detail.id,:lab_category_sub_detail_id => 191,:name=>"" )%>

<% LabSubDetail.create(:lab_detail_id => lab_detail.id,:lab_category_sub_detail_id => 192,:name=>"" )%>

<% LabSubDetail.create(:lab_detail_id => lab_detail.id,:lab_category_sub_detail_id => 193,:name=>"" )%>

<% LabSubDetail.create(:lab_detail_id => lab_detail.id,:lab_category_sub_detail_id => 194,:name=>"" )%>

PASO 4: TENER ABIERTO EL INDEX DEL MODULO EN PRODUCCION
PASO 5: Subir el archivo de update
PASO 6: comentar las lineas 51,52 y 53
PASO 7: Re subir el archivo comentado (para que ya no cree)