SELECT * FROM activos;
SELECT * FROM eventos;
SELECT e.*, a.tipo, a.criticidad, a.expuesto FROM eventos e JOIN activos a ON e.activo_id=a.activo_id;
SELECT a.tipo, COUNT(*) AS total FROM eventos e JOIN activos a USING(activo_id) GROUP BY a.tipo;
