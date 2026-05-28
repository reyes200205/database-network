-- -- ============================================
-- -- SCRIPTS PARA CONFIGURAR LOS ESCLAVOS
-- -- Ejecutar MANUALMENTE después de levantar Docker
-- -- ============================================

-- -- ============================================
-- -- PASO 1: OBTENER ESTADO DEL MAESTRO
-- -- Ejecutar en el MAESTRO (mysql-master)
-- -- ============================================
-- /*
-- SHOW MASTER STATUS;

-- Anotarás:
--   - File: (ej. mysql-bin.000003)
--   - Position: (ej. 155)
-- */


-- -- ============================================
-- -- PASO 2: CONFIGURAR ESCLAVO 1
-- -- Ejecutar en ESCLAVO 1 (mysql-slave1)
-- -- Reemplaza los valores con los del MASTER STATUS
-- -- ============================================
-- /*
-- CHANGE REPLICATION SOURCE TO
--   SOURCE_HOST='mysql-master',
--   SOURCE_PORT=3306,
--   SOURCE_USER='replica_user',
--   SOURCE_PASSWORD='replica_pass_123',
--   SOURCE_LOG_FILE='mysql-bin.000003',
--   SOURCE_LOG_POS=155;

-- START REPLICA;

-- SHOW REPLICA STATUS\G
-- */


-- -- ============================================
-- -- PASO 3: CONFIGURAR ESCLAVO 2
-- -- Ejecutar en ESCLAVO 2 (mysql-slave2)
-- -- Usa los MISMOS valores del MASTER STATUS
-- -- ============================================
-- /*
-- CHANGE REPLICATION SOURCE TO
--   SOURCE_HOST='mysql-master',
--   SOURCE_PORT=3306,
--   SOURCE_USER='replica_user',
--   SOURCE_PASSWORD='replica_pass_123',
--   SOURCE_LOG_FILE='mysql-bin.000003',
--   SOURCE_LOG_POS=155;

-- START REPLICA;

-- SHOW REPLICA STATUS\G
-- */


-- -- ============================================
-- -- PRUEBA DE REPLICACIÓN
-- -- Ejecutar en el MAESTRO
-- -- ============================================
-- /*
-- USE practica;
-- INSERT INTO companies (name, city) VALUES ('Test Company Docker', 'Test City');
-- */

-- -- ============================================
-- -- VERIFICAR EN LOS ESCLAVOS
-- -- Ejecutar en ESCLAVO 1 y ESCLAVO 2
-- -- ============================================
-- /*
-- USE practica;
-- SELECT * FROM companies WHERE name = 'Test Company Docker';
-- */
