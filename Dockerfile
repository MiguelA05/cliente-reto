# Imagen base con Nginx (servidor web)
FROM nginx:alpine

# Elimina configuración por defecto (opcional)
RUN rm -rf /usr/share/nginx/html/*


# Copia tu frontend (HTML, CSS, JS) al directorio público de Nginx
COPY public/ /usr/share/nginx/html

# Ajusta permisos para evitar errores de Forbidden
RUN chmod -R 755 /usr/share/nginx/html

# Expone el puerto 80 para acceder al frontend
EXPOSE 80

# Comando de inicio de Nginx
CMD ["nginx", "-g", "daemon off;"]