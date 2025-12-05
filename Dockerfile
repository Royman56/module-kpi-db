# Usa la imagen base de PostgreSQL 17
FROM registry.gitlab.com/sixbell/automation/mirror-docker/postgres:17

# Copia los scripts dentro del contenedor
COPY structure/*.sql /docker-entrypoint-initdb.d/

# Asegurar permisos
RUN chmod 755 /docker-entrypoint-initdb.d/*.sql
