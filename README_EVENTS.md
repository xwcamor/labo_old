
#muestra eventos
SHOW VARIABLES LIKE 'event_scheduler';

# activar si no esta activo
SET GLOBAL event_scheduler = ON;



## ELIMINAR
DROP EVENT IF EXISTS update_is_urgent;


## MOSTRAR
SHOW EVENTS;


## CREAR
## CONDICION TODOS LOS DIAS cuando son menores a 2 y estado 0 y deliver not null

CREATE EVENT IF NOT EXISTS update_is_urgent
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
  UPDATE rems
  SET is_urgent = CASE
    WHEN date_deliver IS NOT NULL AND state = 0 AND DATEDIFF(date_deliver, CURRENT_DATE) <= 2 THEN 1
    ELSE 0
  END;


## EJECUTAR MANUAL
UPDATE rems
SET is_urgent = CASE
  WHEN date_deliver IS NOT NULL AND state = 0 AND DATEDIFF(date_deliver, CURRENT_DATE) <= 2 THEN 1
  ELSE 0
END;  