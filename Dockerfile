FROM nginx:alpine

# Config con gzip y cache-control para los estáticos
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Todo el contenido del repo se hornea dentro de la imagen -> no necesitas
# tocar el host ni el servidor por SSH para desplegar: cada `git push` (o subida
# web a GitHub) dispara un build nuevo en Coolify.
COPY . /usr/share/nginx/html

EXPOSE 80
