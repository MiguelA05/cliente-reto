# Imagen base con Nginx (servidor web)
FROM nginx:alpine

# Limpiar contenido por defecto
RUN rm -rf /usr/share/nginx/html/*

# Eliminar configuración por defecto de nginx
RUN rm -f /etc/nginx/conf.d/default.conf

# Copiar archivos del frontend
COPY public/ /usr/share/nginx/html

# Copiar configuración personalizada de nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Dar permisos de ejecución
RUN chmod -R 755 /usr/share/nginx/html

# Exponer puerto 80
EXPOSE 80

# Comando por defecto
CMD ["nginx", "-g", "daemon off;"]