-- ============================================
-- CONFIGURACIÓN DEL MAESTRO - REPLICACIÓN
-- ============================================

-- Crear usuario para la replicación
CREATE USER IF NOT EXISTS 'replica_user'@'%' IDENTIFIED WITH mysql_native_password BY 'replica_pass_123';

-- Otorgar permisos de replicación
GRANT REPLICATION SLAVE ON *.* TO 'replica_user'@'%';

-- Aplicar cambios
FLUSH PRIVILEGES;

-- Verificar que el usuario fue creado correctamente
SELECT User, Host FROM mysql.user WHERE User = 'replica_user';
