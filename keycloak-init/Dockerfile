FROM alpine:latest

# Instalar dependencias
RUN apk add --no-cache curl jq bash

# Copiar script de inicialización
COPY init-keycloak.sh /init-keycloak.sh

# Dar permisos de ejecución
RUN chmod +x /init-keycloak.sh

# Comando por defecto
CMD ["/init-keycloak.sh"]
