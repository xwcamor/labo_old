
registros de muestras
SELECT * FROM `lab_details` where lab_detail_type_id = 2

registros de Nº de Muestra
SELECT id FROM lab_category_sub_details where name = "Nº de Muestra" AND deleted=0

registros a analizar
SELECT * FROM lab_sub_details where deleted=0 AND lab_detail_id IN (SELECT id FROM lab_details where lab_detail_type_id = 2 AND deleted=0 ) AND lab_category_sub_detail_id IN (SELECT id FROM lab_category_sub_details where name = "Nº de Muestra" AND deleted=0 ) ORDER BY `lab_sub_details`.`name` ASC

registros a analizar 2
SELECT labs.lab_category_detail_id as lab_category_detail_id, lab_sub_details.name as name
FROM lab_sub_details
INNER JOIN lab_details ON lab_details.id = lab_sub_details.lab_detail_id 
INNER JOIN labs ON labs.id = lab_details.lab_id
WHERE
    lab_details.deleted=0 
AND lab_details.lab_detail_type_id = 2
AND labs.deleted=0 
AND lab_sub_details.deleted=0 
AND lab_sub_details.lab_detail_id IN (SELECT id FROM lab_details where lab_detail_type_id = 2 AND deleted=0 ) 
AND lab_sub_details.lab_category_sub_detail_id IN (SELECT id FROM lab_category_sub_details WHERE name = "Nº de Muestra" AND deleted=0 )



 
#############################
Mostrar duplicados por conteo


SELECT 
    name,
    COUNT(lab_category_sub_detail_id)
FROM lab_sub_details 
WHERE deleted=0 AND lab_detail_id IN (SELECT id FROM lab_details where lab_detail_type_id = 2 AND deleted=0 ) AND lab_category_sub_detail_id IN (SELECT id FROM lab_category_sub_details where name = "Nº de Muestra" AND deleted=0 ) 

GROUP BY lab_category_sub_detail_id,name
HAVING COUNT(lab_category_sub_detail_id) > 1  
ORDER BY `COUNT(lab_category_sub_detail_id)`  DESC

#########################
Mostrar duplicados por modulo

SELECT 
lab_sub_details.name as 'num_muestra',
COUNT(lab_sub_details.name) as 'conteo' ,
lab_category_details.name as 'modulo' 
FROM lab_sub_details 
INNER JOIN lab_category_sub_details ON lab_category_sub_details.id = lab_sub_details.lab_category_sub_detail_id 
INNER JOIN lab_category_details ON lab_category_details.id = lab_category_sub_details.lab_category_detail_id 
WHERE
lab_sub_details.deleted=0 
AND lab_sub_details.lab_detail_id IN (SELECT id FROM lab_details where lab_detail_type_id = 2 
AND deleted=0 ) AND lab_sub_details.lab_category_sub_detail_id IN (SELECT id FROM lab_category_sub_details where name = "Nº de Muestra" AND deleted=0 ) 
GROUP BY lab_sub_details.name, lab_category_details.name 
HAVING COUNT(lab_sub_details.name) >= 2