# 📋 CHEATSHEET: Replicación Docker - Referencia Rápida

⚠️ **IMPORTANTE: Se cambió a puertos 3316, 3317, 3318 para evitar conflicto con MySQL local**

## 🚀 Inicio (60 segundos)

```bash
# Terminal 1: Levantar Docker
cd database-network
docker-compose up -d

# Esperar 5-10 segundos a que los contenedores arranquen
sleep 10
```cd database-network
docker-compose up -d

---

## 📊 Paso 1: Obtener Coordenadas del Maestro

```bash
# Terminal 2
docker exec -it mysql-master mysql -u root -ppassword -e "SHOW MASTER STATUS;"
```

**Resultado (anota estos valores):**
```
File: mysql-bin.000003
Position: 157
```

---

## ⚙️ Paso 2: Configurar Esclavo 1

```bash
# Terminal 3: Conectarse
docker exec -it mysql-slave1 mysql -u root -ppassword

# Luego pega ADENTRO del mysql:
```

```sql
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST='mysql-master',
  SOURCE_PORT=3306,
  SOURCE_USER='replica_user',
  SOURCE_PASSWORD='replica_pass_123',
  SOURCE_LOG_FILE='mysql-bin.000003',
  SOURCE_LOG_POS=157;

START REPLICA;

SHOW REPLICA STATUS\G
```

**Busca:**
```
Replica_IO_Running: Yes        ✅
Replica_SQL_Running: Yes       ✅
Seconds_Behind_Source: 0       ✅
```

---

## ⚙️ Paso 3: Configurar Esclavo 2

```bash
# Terminal 4: Conectarse
docker exec -it mysql-slave2 mysql -u root -ppassword

# Luego pega ADENTRO del mysql (MISMOS valores que Esclavo 1):
```

```sql
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST='mysql-master',
  SOURCE_PORT=3306,
  SOURCE_USER='replica_user',
  SOURCE_PASSWORD='replica_pass_123',
  SOURCE_LOG_FILE='mysql-bin.000003',
  SOURCE_LOG_POS=157;

START REPLICA;

SHOW REPLICA STATUS\G
```

---

## ✅ Paso 4: Verificar Replicación

### En Maestro (Terminal 2):
```bash
docker exec -it mysql-master mysql -u root -ppassword -e "USE practica; INSERT INTO companies (name, city) VALUES ('EXPOSICIÓN', 'ÉXITO');"
```

### En Esclavo 1 (Terminal 3):
```bash
docker exec -it mysql-slave1 mysql -u root -ppassword -e "USE practica; SELECT * FROM companies WHERE name='EXPOSICIÓN';"
```

### En Esclavo 2 (Terminal 4):
```bash
docker exec -it mysql-slave2 mysql -u root -ppassword -e "USE practica; SELECT * FROM companies WHERE name='EXPOSICIÓN';"
```

**Esperado:**
```
+----+-----+----------+-----+
| id | name | city | created_at |
+----+-----+----------+-----+
| XX | EXPOSICIÓN | ÉXITO | 2026-... |
+----+-----+----------+-----+
```

---

## 🔴 Si Algo Falla

### ❌ Replica_IO_Running: No

```bash
# En Terminal Maestro:
docker exec -it mysql-master mysql -u root -ppassword -e "SELECT User FROM mysql.user WHERE User='replica_user';"

# Debe salir:
# User
# replica_user
```

Si NO aparece → los volúmenes no se inicializaron bien:
```bash
docker-compose down -v
docker-compose up -d
sleep 10
# Vuelve a intentar desde Paso 1
```

### ❌ Seconds_Behind_Source: -1 (conectando)

Es normal al principio. Espera 5-10 segundos y repite:
```sql
SHOW REPLICA STATUS\G
```

---

## 🧹 Limpiar y Empezar de Cero

```bash
# Detener todo
docker-compose down

# Borrar volúmenes (datos)
docker-compose down -v

# Levantar de nuevo
docker-compose up -d

# Esperar
sleep 10

# Vuelve a Paso 1
```

---

## 📞 Puertos

⚠️ **IMPORTANTE: Puertos Actualizados (para evitar conflicto con MySQL local)**

- **Maestro**: `localhost:3316` (antes era 3306)
- **Esclavo 1**: `localhost:3317` (antes era 3307)
- **Esclavo 2**: `localhost:3318` (antes era 3308)

**Nota:** Los puertos INTERNOS de Docker siguen siendo 3306, solo cambiaron los externos.

---

## 🔑 Credenciales

- **Usuario**: `root`
- **Contraseña**: `password`
- **Réplica User**: `replica_user`
- **Réplica Pass**: `replica_pass_123`

---

## 📂 Archivos Importantes

```
docker-compose.yml          ← Configuración de contenedores
.env                        ← Variables (contraseñas, etc)
initialization/
  ├── 01-master.sql        ← Crea usuario de replicación
  ├── 02-slave-setup.sql   ← Referencia de comandos
  └── structure.sql        ← Tablas e insertos
MANUAL_REPLICACION_DOCKER.md       ← Manual detallado
TEORIA_REPLICACION_DOCKER.md       ← Conceptos teóricos
```

---

## 🎯 Demostración Rápida (Para Exposición)

**Tiempo total: 5-7 minutos**

```bash
# 1. Levantar (30 seg)
docker-compose up -d && sleep 10

# 2. Maestro status (10 seg)
docker exec -it mysql-master mysql -u root -ppassword -e "SHOW MASTER STATUS;"

# 3. Configurar Esclavo 1 (1 min)
# [Abrir terminal y ejecutar comando de CHANGE REPLICATION SOURCE]

# 4. Ver status (10 seg)
docker exec -it mysql-slave1 mysql -u root -ppassword -e "SHOW REPLICA STATUS\G" | grep -E "Running|Behind"

# 5. Insertar dato (10 seg)
docker exec -it mysql-master mysql -u root -ppassword -e "USE practica; INSERT INTO companies (name, city) VALUES ('Demo', 'Éxito');"

# 6. Verificar en Esclavo (10 seg)
docker exec -it mysql-slave1 mysql -u root -ppassword -e "USE practica; SELECT * FROM companies WHERE name='Demo';"

# 7. Mostrar estructura de red (20 seg)
docker network inspect database-network_mysql-network
```

**Resultado:** Todos verán cómo el dato se replicó automáticamente ✅

---

## 💡 Tips Para la Exposición

1. **Práctica antes:** Hazlo una vez completo sin público
2. **Velocidad:** Ten preparadas las terminales/scripts
3. **Visualización:** Muestra los logs con `docker logs -f mysql-master`
4. **Explicación:** Señala los logs binarios mientras insertas
5. **Backup plan:** Aunque funcione, ten comandos de rollback listos

---

**Última revisión:**
```bash
# Verificar que TODO funciona antes de exposición
docker exec -it mysql-master mysql -u root -ppassword -e "SHOW MASTER STATUS;"
docker exec -it mysql-slave1 mysql -u root -ppassword -e "SHOW REPLICA STATUS\G"
docker exec -it mysql-slave2 mysql -u root -ppassword -e "SHOW REPLICA STATUS\G"

# Los tres deben mostrar estado "Running"
```

✅ **¡Listo para exponer!**
