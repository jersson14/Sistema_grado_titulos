-- Diagnóstico: solo consulta, no cambia nada. Ejecutar primero en la base de producción.

-- 1) Cotejamiento de la base y de los procedimientos.
--    Si alguna fila dice algo distinto de utf8mb4_unicode_ci, hace falta el archivo 03.
SELECT 'base de datos' AS que, @@collation_database AS cotejamiento, 1 AS cantidad
UNION ALL
SELECT 'procedimientos y funciones', DATABASE_COLLATION, COUNT(*)
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE()
GROUP BY DATABASE_COLLATION;

-- 2) Cotejamiento de las tablas (debería ser utf8mb4_unicode_ci en todas).
SELECT TABLE_COLLATION AS cotejamiento_tablas, COUNT(*) AS tablas
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
GROUP BY TABLE_COLLATION;

-- 3) Columnas repetidas en SP_REGISTRAR_BACHILLER.
--    Si columnas_repetidas = 1, hace falta el archivo 02 (o el 03, que ya lo incluye).
SELECT LOCATE('DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA,DET_ETNICA', ROUTINE_DEFINITION) > 0 AS columnas_repetidas
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE() AND ROUTINE_NAME = 'SP_REGISTRAR_BACHILLER';
